INSERT INTO CURSOS (nome, area, turno, campus) 
VALUES ('Sistemas de Informação', 'Tecnologia', 'Noturno', 'Mooca');

INSERT INTO CURSOS (nome, area, turno, campus) 
VALUES ('Engenharia de Software', 'Exatas', 'Matutino', 'Mooca');

INSERT INTO MATERIAIS (nome, nivel_nociv, pontos_por_kg, unidade) 
VALUES ('Garrafa PET', 'Baixo', 10.00, 'kg');

INSERT INTO MATERIAIS (nome, nivel_nociv, pontos_por_kg, unidade) 
VALUES ('Alumínio (Latas)', 'Médio', 25.50, 'kg');

INSERT INTO MATERIAIS (nome, nivel_nociv, pontos_por_kg, unidade) 
VALUES ('Papelão', 'Baixo', 5.00, 'kg');

INSERT INTO CICLOS (nome, data_inicio_coleta, data_fim_coleta, status) 
VALUES ('Ciclo 2026/1', TO_DATE('2026-03-01', 'YYYY-MM-DD'), TO_DATE('2026-06-30', 'YYYY-MM-DD'), 'Em Andamento');

INSERT INTO LIXEIRAS (codigo_identificacao, localizacao, status) 
VALUES ('LIX-MOOCA-01', 'Bloco A - Térreo', 'Ativa');

INSERT INTO LIXEIRAS (codigo_identificacao, localizacao, status) 
VALUES ('LIX-MOOCA-01', 'Entrada Principal', 'Ativa');

INSERT INTO ALUNOS (id_curso, nome, email, matricula) 
VALUES (1, 'Ana Silva', 'ana.silva@aluno.edu', '20260101');

INSERT INTO ALUNOS (id_curso, nome, email, matricula) 
VALUES (2, 'Carlos Souza', 'carlos.souza@aluno.edu', '20260102');

INSERT INTO RESPONSAVEIS (nome, email, senha_hash, tipo, id_curso) 
VALUES ('Prof. Roberto Carlos', 'roberto.carlos@univ.edu', 'hash_senha_segura_123', 'Professor', 1);

INSERT INTO ENTREGAS (id_aluno, id_material, id_ciclo, id_lixeira, url_foto, quantidade_kg, status, observacao) 
VALUES (1, 1, 1, 1, 'https://drive.google.com/uc?id=exemplo_foto_pet_01', 1.500, 'Pendente', 'Garrafas amassadas limpas');

INSERT INTO ENTREGAS (id_aluno, id_material, id_ciclo, id_lixeira, url_foto, quantidade_kg, status, observacao) 
VALUES (2, 2, 1, 2, 'https://drive.google.com/uc?id=exemplo_foto_lata_02', 0.800, 'Pendente', 'Latas de alumínio');


INSERT INTO RANKING_HISTORICO (id_ranking, id_aluno, id_ciclo, posicao, total_pontos, data_calculo) 
VALUES (1, 4, 1, 1, 60, TO_DATE('2026-06-25', 'YYYY-MM-DD')); 
INSERT INTO RANKING_HISTORICO (id_ranking, id_aluno, id_ciclo, posicao, total_pontos, data_calculo) 
VALUES (2, 2, 1, 2, 45, TO_DATE('2026-06-25', 'YYYY-MM-DD')); -- 
INSERT INTO RANKING_HISTORICO (id_ranking, id_aluno, id_ciclo, posicao, total_pontos, data_calculo) 
VALUES (3, 7, 1, 3, 32, TO_DATE('2026-06-25', 'YYYY-MM-DD')); 

INSERT INTO RANKING_HISTORICO (id_ranking, id_aluno, id_ciclo, posicao, total_pontos, data_calculo) 
VALUES (4, 1, 1, 4, 25, TO_DATE('2026-06-25', 'YYYY-MM-DD')); 



INSERT INTO GANHADORES_CERTIFICADO (id_ganhador, id_aluno, id_ciclo, total_pontos, posicao_final, data_confirmacao, horas_complementares, certificado_emitido)
VALUES (1, 4, 1, 60, 1, TO_DATE('2026-06-26', 'YYYY-MM-DD'), 80, 'S');

INSERT INTO GANHADORES_CERTIFICADO (id_ganhador, id_aluno, id_ciclo, total_pontos, posicao_final, data_confirmacao, horas_complementares, certificado_emitido)
VALUES (2, 2, 1, 45, 2, TO_DATE('2026-06-26', 'YYYY-MM-DD'), 80, 'S');

INSERT INTO GANHADORES_CERTIFICADO (id_ganhador, id_aluno, id_ciclo, total_pontos, posicao_final, data_confirmacao, horas_complementares, certificado_emitido)
VALUES (3, 7, 1, 32, 3, TO_DATE('2026-06-27', 'YYYY-MM-DD'), 80, 'N');


INSERT INTO CONVERSAS (id_conversas, id_aluno, titulo_chat, data_criacao)
VALUES (1, 1, 'Dúvida sobre descarte de lixo eletrônico', TO_TIMESTAMP('2026-11-20 19:10:00', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO CONVERSAS (id_conversas, id_aluno, titulo_chat, data_criacao)
VALUES (2, 4, 'Pontuação e certificado de 80h', TO_TIMESTAMP('2026-11-22 14:30:00', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO CONVERSAS (id_conversas, id_aluno, titulo_chat, data_criacao)
VALUES (3, 3, 'Lixeiras ativas no Campus Mooca', TO_TIMESTAMP('2026-11-27 14:05:00', 'YYYY-MM-DD HH24:MI:SS'));


INSERT INTO MENSAGENS (id_mensagem, id_conversas, remetente, conteudo, tokens_utilizados, data_envio)
VALUES (1, 1, 'system', 'Você é o assistente virtual do Sistema Sustentável do Campus Mooca (cursos de Tecnologia). Ajude os alunos com regras de reciclagem, pontuação e localização das lixeiras.', 45, TO_TIMESTAMP('2026-11-20 19:10:00', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO MENSAGENS (id_mensagem, id_conversas, remetente, conteudo, tokens_utilizados, data_envio)
VALUES (2, 1, 'user', 'Oi! Tenho umas placas-mãe velhas e cabos de rede. Quanto vale cada quilo e onde posso entregar na Mooca?', 28, TO_TIMESTAMP('2026-11-20 19:10:15', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO MENSAGENS (id_mensagem, id_conversas, remetente, conteudo, tokens_utilizados, data_envio)
VALUES (3, 1, 'assistant', 'Olá, Lucas! Lixo Eletrônico e Pilhas é a categoria de maior pontuação: vale 50 pontos por kg. No Campus Mooca, você pode depositar nas lixeiras ativas LIX-MOO-01 (Bloco A - Hall Principal), LIX-MOO-02 (Bloco B - Praça de Alimentação) ou LIX-MOO-03 (Bloco C - Entrada da Biblioteca). Lembre-se de tirar uma foto nítida do material na balança antes de finalizar o envio!', 92, TO_TIMESTAMP('2026-11-20 19:10:18', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO MENSAGENS (id_mensagem, id_conversas, remetente, conteudo, tokens_utilizados, data_envio)
VALUES (4, 2, 'user', 'Quantos pontos eu tenho agora no Ciclo 2026/2 e como faço para baixar meu certificado do semestre passado?', 26, TO_TIMESTAMP('2026-11-22 14:30:10', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO MENSAGENS (id_mensagem, id_conversas, remetente, conteudo, tokens_utilizados, data_envio)
VALUES (5, 2, 'assistant', 'Parabéns, Beatriz! Você lidera o Ciclo 2026/2 com 120 pontos acumulados em 2 entregas aprovadas. Sobre o Ciclo 2026/1, em que você ficou em 1º lugar com 60 pontos, seu certificado de 80 horas complementares já está com status emitido e disponível na aba "Meus Certificados" do seu perfil.', 84, TO_TIMESTAMP('2026-11-22 14:30:14', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO MENSAGENS (id_mensagem, id_conversas, remetente, conteudo, tokens_utilizados, data_envio)
VALUES (6, 3, 'user', 'A lixeira perto dos laboratórios de TI está funcionando hoje?', 15, TO_TIMESTAMP('2026-11-27 14:05:05', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO MENSAGENS (id_mensagem, id_conversas, remetente, conteudo, tokens_utilizados, data_envio)
VALUES (7, 3, 'assistant', 'No momento, a lixeira LIX-MOO-04 (Bloco D - Laboratórios de TI) encontra-se em manutenção. Para registrar sua entrega hoje sem problemas, utilize a LIX-MOO-02 (Bloco B - Praça de Alimentação), que é a mais próxima e está operando normalmente.', 68, TO_TIMESTAMP('2026-11-27 14:05:09', 'YYYY-MM-DD HH24:MI:SS'));

COMMIT;