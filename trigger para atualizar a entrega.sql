CREATE OR REPLACE TRIGGER TRG_ATUALIZA_PONTUACOES
AFTER INSERT OR UPDATE OF status ON ENTREGAS
FOR EACH ROW
DECLARE
    v_pontos_por_kg MATERIAIS.pontos_por_kg%TYPE;
    v_pontos_ganhos NUMBER := 0;
BEGIN
    IF INSERTING THEN
        MERGE INTO PONTUACOES_GERAIS pg
        USING (SELECT :NEW.id_aluno AS id_aluno FROM DUAL) src
        ON (pg.id_aluno = src.id_aluno)
        WHEN MATCHED THEN
            UPDATE SET pg.total_entregas = pg.total_entregas + 1,
                       pg.ultima_atualizacao = SYSDATE
        WHEN NOT MATCHED THEN
            INSERT (id_aluno, total_pontos, total_entregas, total_entregas_aprovadas, ultima_atualizacao)
            VALUES (:NEW.id_aluno, 0, 1, 0, SYSDATE);
    END IF;

    IF (INSERTING AND :NEW.status = 'Aprovado') OR 
       (UPDATING AND :NEW.status = 'Aprovado' AND NVL(:OLD.status, 'Pendente') <> 'Aprovado') THEN
       
        SELECT pontos_por_kg INTO v_pontos_por_kg
        FROM MATERIAIS
        WHERE id_material = :NEW.id_material;

        v_pontos_ganhos := ROUND(:NEW.quantidade_kg * v_pontos_por_kg);

        MERGE INTO PONTUACOES_CICLO pc
        USING (SELECT :NEW.id_aluno AS id_aluno, :NEW.id_ciclo AS id_ciclo FROM DUAL) src
        ON (pc.id_aluno = src.id_aluno AND pc.id_ciclo = src.id_ciclo)
        WHEN MATCHED THEN
            UPDATE SET pc.total_pontos = pc.total_pontos + v_pontos_ganhos,
                       pc.total_entregas = pc.total_entregas + 1,
                       pc.data_calculo = SYSDATE
        WHEN NOT MATCHED THEN
            INSERT (id_pont_ciclo, id_aluno, id_ciclo, total_pontos, total_entregas, data_calculo)
            VALUES ((SELECT NVL(MAX(id_pont_ciclo), 0) + 1 FROM PONTUACOES_CICLO), :NEW.id_aluno, :NEW.id_ciclo, v_pontos_ganhos, 1, SYSDATE);

        MERGE INTO PONTUACOES_GERAIS pg
        USING (SELECT :NEW.id_aluno AS id_aluno FROM DUAL) src
        ON (pg.id_aluno = src.id_aluno)
        WHEN MATCHED THEN
            UPDATE SET pg.total_pontos = pg.total_pontos + v_pontos_ganhos,
                       pg.total_entregas_aprovadas = pg.total_entregas_aprovadas + 1,
                       pg.ultima_atualizacao = SYSDATE
        WHEN NOT MATCHED THEN
            INSERT (id_aluno, total_pontos, total_entregas, total_entregas_aprovadas, ultima_atualizacao)
            VALUES (:NEW.id_aluno, v_pontos_ganhos, 1, 1, SYSDATE);
    END IF;
END;
/