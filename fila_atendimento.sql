-- =========================================================================
-- ARQUIVO: FUNCIONÁRIOS NO TURNO, SALAS DE TRIAGEM E FILA DE ATENDIMENTO
-- Telas: Classificação de Pacientes e Fila de Atendimento
-- Complementa as tabelas que já existem nos outros arquivos, sem recriá-las.
-- Ordem de execução (este arquivo é o ÚLTIMO):
--   1. cadastro_dos_pacientes.sql
--   2. funcionarios_e_alas.sql
--   3. triagem_e_atendimento.sql
--   4. encaminhamento_auditoria_lgpd.sql
--   5. fila_atendimento.sql
-- =========================================================================

USE triagem_hospital;

-- =========================================================================
-- 1. ESTRUTURA DAS TABELAS (DDL)
-- =========================================================================

-- 1.1 Tabelas novas
CREATE TABLE salas_triagem (
    id_sala INT AUTO_INCREMENT PRIMARY KEY,
    nome_sala VARCHAR(50) NOT NULL UNIQUE,
    status VARCHAR(30) NOT NULL DEFAULT 'Disponível'
);

CREATE TABLE turnos_funcionarios (
    id_turno INT AUTO_INCREMENT PRIMARY KEY,
    id_funcionario INT NOT NULL,
    turno VARCHAR(20) NOT NULL,
    ip_terminal VARCHAR(45) NOT NULL,
    ativo BOOLEAN DEFAULT TRUE,
    FOREIGN KEY (id_funcionario) REFERENCES funcionarios(id_funcionario)
);

-- 1.2 Colunas novas em tabelas que já existem
-- funcionarios (funcionarios_e_alas.sql): disponibilidade para o card de médicos
ALTER TABLE funcionarios
ADD COLUMN disponivel BOOLEAN DEFAULT TRUE;

-- atendimentos (triagem_e_atendimento.sql): ala de destino, tempo de espera e última atualização
ALTER TABLE atendimentos
ADD COLUMN id_ala INT NULL,
ADD COLUMN tempo_espera_min INT NOT NULL DEFAULT 0 CHECK (tempo_espera_min >= 0),
ADD COLUMN data_hora_atualizacao DATETIME DEFAULT CURRENT_TIMESTAMP,
ADD CONSTRAINT fk_atendimentos_ala FOREIGN KEY (id_ala) REFERENCES alas_hospital(id_ala);

-- triagens (triagem_e_atendimento.sql): sala onde a triagem foi feita
ALTER TABLE triagens
ADD COLUMN id_sala INT NULL,
ADD CONSTRAINT fk_triagens_sala FOREIGN KEY (id_sala) REFERENCES salas_triagem(id_sala);

-- classificacoes_risco (encaminhamento_auditoria_lgpd.sql): controle de reclassificação
ALTER TABLE classificacoes_risco
ADD COLUMN reclassificacao VARCHAR(50) DEFAULT 'Mantido';

-- =========================================================================
-- 2. INSERÇÃO DE DADOS DE EXEMPLO (DML)
-- =========================================================================

-- Alas que a fila usa e que ainda não existiam em alas_hospital
INSERT INTO alas_hospital (divisao) VALUES
('Clínica Médica'),
('Ortopedia'),
('Emergência');

INSERT INTO salas_triagem (nome_sala, status) VALUES
('Sala Triagem 01', 'Em uso'),
('Sala Triagem 02', 'Em uso'),
('Sala Triagem 03', 'Disponível');

-- Funcionários do Pronto-Socorro no turno da tarde (já cadastrados em funcionarios_e_alas.sql)
-- 1 Ana Beatriz Silva, 2 Carlos Eduardo Mendes, 3 Mariana Costa Oliveira, 4 João Pedro Santos
-- IPs iguais aos usados nos logs de auditoria
INSERT INTO turnos_funcionarios (id_funcionario, turno, ip_terminal, ativo) VALUES
(1, 'Tarde', '192.168.1.08', TRUE),
(2, 'Tarde', '192.168.1.21', TRUE),
(3, 'Tarde', '192.168.1.14', TRUE),
(4, 'Tarde', '192.168.1.25', TRUE);

-- Médico indisponível no momento (Gustavo Henrique Castro, Cardiologia)
UPDATE funcionarios SET disponivel = FALSE WHERE id_funcionario = 14;

-- Situação de cada atendimento na fila, depois da classificação e do encaminhamento
UPDATE atendimentos SET id_ala = (SELECT id_ala FROM alas_hospital WHERE divisao = 'Clínica Médica'),
    tempo_espera_min = 15, status = 'Em espera', data_hora_atualizacao = '2026-12-01 16:26:00'
WHERE id_atendimento = 101;

UPDATE atendimentos SET id_ala = (SELECT id_ala FROM alas_hospital WHERE divisao = 'Pronto-Socorro'),
    tempo_espera_min = 25, status = 'Aguardando', data_hora_atualizacao = '2026-12-01 16:40:00'
WHERE id_atendimento = 102;

UPDATE atendimentos SET id_ala = (SELECT id_ala FROM alas_hospital WHERE divisao = 'Ortopedia'),
    tempo_espera_min = 20, status = 'Em espera', data_hora_atualizacao = '2026-12-01 17:22:00'
WHERE id_atendimento = 103;

UPDATE atendimentos SET id_ala = (SELECT id_ala FROM alas_hospital WHERE divisao = 'Clínica Médica'),
    tempo_espera_min = 10, status = 'Em espera', data_hora_atualizacao = '2026-12-01 17:52:00'
WHERE id_atendimento = 104;

UPDATE atendimentos SET id_ala = (SELECT id_ala FROM alas_hospital WHERE divisao = 'Pronto-Socorro'),
    tempo_espera_min = 8, status = 'Em triagem', data_hora_atualizacao = '2026-12-01 17:53:00'
WHERE id_atendimento = 105;

UPDATE atendimentos SET id_ala = (SELECT id_ala FROM alas_hospital WHERE divisao = 'Clínica Médica'),
    tempo_espera_min = 15, status = 'Em atendimento', data_hora_atualizacao = '2026-12-01 15:38:00'
WHERE id_atendimento = 106;

-- Novo atendimento já encaminhado (paciente 7 de cadastro_dos_pacientes.sql)
INSERT INTO atendimentos (id_atendimento, id_pacientes, id_funcionario, data_hora_chegada, forma_chegada, possui_acompanhante, nome_acompanhante, status, id_ala, tempo_espera_min, data_hora_atualizacao) VALUES
(107, 7, 3, '2026-12-01 16:40:00', 'Própria', FALSE, NULL, 'Encaminhado',
 (SELECT id_ala FROM alas_hospital WHERE divisao = 'Clínica Médica'), 30, '2026-12-01 17:10:00');

-- Sala usada em cada triagem (triagens 1 a 4 de triagem_e_atendimento.sql)
UPDATE triagens SET id_sala = 1 WHERE id_triagem IN (1, 2);
UPDATE triagens SET id_sala = 2 WHERE id_triagem IN (3, 4);

-- =========================================================================
-- 3. CONSULTAS - TELA: CLASSIFICAÇÃO DE PACIENTES (DQL)
-- =========================================================================

-- 3.1 Card: aguardando
SELECT COUNT(*) AS aguardando
FROM atendimentos
WHERE status = 'Aguardando';

-- 3.2 Card: triagem
SELECT COUNT(*) AS em_triagem
FROM atendimentos
WHERE status = 'Em triagem';

-- 3.3 Card: encaminhados
SELECT COUNT(*) AS encaminhados
FROM atendimentos
WHERE status = 'Encaminhado';

-- 3.4 Card: tempo médio de espera (em minutos)
SELECT AVG(tempo_espera_min) AS tempo_medio_espera
FROM atendimentos
WHERE status IN ('Aguardando', 'Em triagem');

-- 3.5 Card: total de funcionários do turno
SELECT COUNT(*) AS total_funcionarios_turno
FROM turnos_funcionarios
WHERE ativo = TRUE;

-- 3.6 Modal Expandido (Toque para expandir): área, nome, turno, IP
SELECT
    al.divisao AS area,
    f.nome_funcionario AS nome,
    tf.turno AS turno,
    tf.ip_terminal AS IP
FROM turnos_funcionarios tf
INNER JOIN funcionarios f ON tf.id_funcionario = f.id_funcionario
INNER JOIN divisao_trabalho dt ON dt.funcionario_resp = f.id_funcionario
INNER JOIN alas_hospital al ON dt.divisao = al.divisao
WHERE tf.ativo = TRUE
ORDER BY al.divisao ASC, f.nome_funcionario ASC;

-- 3.7 Tabela principal: prontuário, nome, chegada, espera, situação
SELECT
    p.numero_carteirinha AS prontuario,
    p.nome AS nome,
    a.data_hora_chegada AS chegada,
    a.tempo_espera_min AS espera,
    a.status AS situacao
FROM atendimentos a
INNER JOIN pacientes p ON a.id_pacientes = p.id_pacientes
WHERE a.status IN ('Aguardando', 'Em triagem', 'Encaminhado')
ORDER BY a.data_hora_chegada ASC;

-- 3.8 Card lateral: salas de triagem em uso
SELECT nome_sala, status
FROM salas_triagem
WHERE status = 'Em uso'
ORDER BY nome_sala ASC;

-- 3.9 Card lateral: médicos(as) disponíveis
SELECT
    f.nome_funcionario AS medico,
    al.divisao AS area
FROM funcionarios f
INNER JOIN divisao_trabalho dt ON dt.funcionario_resp = f.id_funcionario
INNER JOIN alas_hospital al ON dt.divisao = al.divisao
WHERE f.cargo = 'Doutor'
  AND f.disponivel = TRUE
  AND f.ativo = TRUE
ORDER BY f.nome_funcionario ASC;

-- 3.10 Card lateral: total de pacientes
SELECT COUNT(*) AS total_pacientes
FROM atendimentos;

-- =========================================================================
-- 4. CONSULTAS - TELA: FILA DE ATENDIMENTO (DQL)
-- =========================================================================

-- 4.1 Card: Em triagem
SELECT COUNT(*) AS em_triagem
FROM atendimentos
WHERE status = 'Em triagem';

-- 4.2 Card: Encaminhados
SELECT COUNT(*) AS encaminhados
FROM atendimentos
WHERE status = 'Encaminhado';

-- 4.3 Card: Em espera
SELECT COUNT(*) AS em_espera
FROM atendimentos
WHERE status = 'Em espera';

-- 4.4 Card: Em atendimento
SELECT COUNT(*) AS em_atendimento
FROM atendimentos
WHERE status = 'Em atendimento';

-- 4.5 Card: Tempo de espera médio
SELECT AVG(tempo_espera_min) AS tempo_espera_medio
FROM atendimentos
WHERE status = 'Em espera';

-- 4.6 Tabela principal da Fila de Atendimento (Nível de urgência por COR)
SELECT
    p.numero_carteirinha AS prontuario,
    p.nome AS nome,
    al.divisao AS ala_hospitalar,
    a.status AS status,
    nr.cor AS nivel_risco,
    cr.reclassificacao AS reclassificacao
FROM atendimentos a
INNER JOIN pacientes p ON a.id_pacientes = p.id_pacientes
INNER JOIN alas_hospital al ON a.id_ala = al.id_ala
INNER JOIN triagens t ON a.id_atendimento = t.id_atendimento
INNER JOIN classificacoes_risco cr ON t.id_triagem = cr.id_triagem
INNER JOIN niveis_risco nr ON cr.id_nivel_confirmado = nr.id_nivel_risco
WHERE a.status IN ('Em espera', 'Em atendimento', 'Encaminhado', 'Em triagem')
ORDER BY nr.prioridade ASC, a.tempo_espera_min DESC;

-- 4.7 Rodapé: Atualizado por último em
SELECT MAX(data_hora_atualizacao) AS atualizado_por_ultimo_em
FROM atendimentos;

-- 4.8 Rodapé: Legenda status por cor (Verde/Amarelo/Vermelho = em espera; Azul = em atendimento)
SELECT
    nr.cor AS cor,
    a.status AS status,
    COUNT(*) AS total
FROM atendimentos a
INNER JOIN triagens t ON a.id_atendimento = t.id_atendimento
INNER JOIN classificacoes_risco cr ON t.id_triagem = cr.id_triagem
INNER JOIN niveis_risco nr ON cr.id_nivel_confirmado = nr.id_nivel_risco
WHERE a.status IN ('Em espera', 'Em atendimento')
GROUP BY nr.cor, a.status, nr.prioridade
ORDER BY nr.prioridade ASC;

-- =========================================================================
-- 5. EXEMPLOS DE ATUALIZAÇÃO E RECLASSIFICAÇÃO POR COR (DML)
-- =========================================================================

-- Atualizar situação do paciente na fila (botão Atualizar / mudança de etapa)
UPDATE atendimentos
SET status = 'Em atendimento',
    data_hora_atualizacao = '2026-12-01 18:00:00'
WHERE id_atendimento = 104;

-- Reclassificar nível de urgência por cor (ex.: alterar de Laranja para Amarelo)
UPDATE classificacoes_risco
SET id_nivel_confirmado = 3,
    reclassificacao = 'Reclassificado (Laranja -> Amarelo)',
    justificativa_alteracao = 'Sangramento controlado no curativo inicial'
WHERE id_classificacao = 2;
