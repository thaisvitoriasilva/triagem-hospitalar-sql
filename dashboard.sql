USE triagem_hospital;

-- =========================================================================
-- 1.1 ESTRUTURA DAS TABELAS DO DASHBOARD (DDL)
-- =========================================================================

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

-- Disponibilidade para o card lateral de médicos(as) disponíveis
ALTER TABLE funcionarios
ADD COLUMN disponivel BOOLEAN DEFAULT TRUE;

-- Sala onde cada triagem foi realizada
ALTER TABLE triagens
ADD COLUMN id_sala INT NULL,
ADD CONSTRAINT fk_triagens_sala FOREIGN KEY (id_sala) REFERENCES salas_triagem(id_sala);

-- Ala, tempo de espera e horário de atualização nos atendimentos
ALTER TABLE atendimentos
ADD COLUMN id_ala INT NULL,
ADD COLUMN tempo_espera_min INT NOT NULL DEFAULT 0 CHECK (tempo_espera_min >= 0),
ADD COLUMN data_hora_atualizacao DATETIME DEFAULT CURRENT_TIMESTAMP,
ADD CONSTRAINT fk_atendimentos_ala FOREIGN KEY (id_ala) REFERENCES alas_hospital(id_ala);

-- =========================================================================
-- 1.2 DADOS DE EXEMPLO DO DASHBOARD (DML)
-- =========================================================================

INSERT INTO salas_triagem (nome_sala, status) VALUES
('Sala Triagem 01', 'Em uso'),
('Sala Triagem 02', 'Em uso'),
('Sala Triagem 03', 'Disponível');

-- Funcionários do Pronto-Socorro no turno da tarde
INSERT INTO turnos_funcionarios (id_funcionario, turno, ip_terminal, ativo) VALUES
(1, 'Tarde', '192.168.1.08', TRUE),
(2, 'Tarde', '192.168.1.21', TRUE),
(3, 'Tarde', '192.168.1.14', TRUE),
(4, 'Tarde', '192.168.1.25', TRUE);

-- Médico indisponível no momento (Gustavo Henrique Castro)
UPDATE funcionarios
SET disponivel = FALSE
WHERE id_funcionario = 14;

-- Sala usada em cada triagem (triagens 1 a 4)
UPDATE triagens
SET id_sala = 1
WHERE id_triagem IN (1, 2);

UPDATE triagens
SET id_sala = 2
WHERE id_triagem IN (3, 4);

-- Atualização inicial dos atendimentos na triagem (1 = Pronto-Socorro)
UPDATE atendimentos
SET id_ala = 1,
    tempo_espera_min = 25,
    status = 'Aguardando',
    data_hora_atualizacao = '2026-12-01 16:40:00'
WHERE id_atendimento = 102;

UPDATE atendimentos
SET id_ala = 1,
    tempo_espera_min = 8,
    status = 'Em triagem',
    data_hora_atualizacao = '2026-12-01 17:53:00'
WHERE id_atendimento = 105;

-- =========================================================================
-- 1.3 CONSULTAS E AÇÕES DO DASHBOARD (DQL e DML)
-- =========================================================================

-- Card 1: aguardando
SELECT COUNT(*) AS aguardando
FROM atendimentos
WHERE status = 'Aguardando';

-- Card 2: triagem
SELECT COUNT(*) AS em_triagem
FROM atendimentos
WHERE status = 'Em triagem';

-- Card 3: encaminhados
SELECT COUNT(*) AS encaminhados
FROM atendimentos
WHERE status = 'Encaminhado';

-- Card 4: tempo médio de espera (em minutos)
SELECT AVG(tempo_espera_min) AS tempo_medio_espera
FROM atendimentos
WHERE status IN ('Aguardando', 'Em triagem');

-- Card 5: total de funcionários do turno
SELECT COUNT(*) AS total_funcionarios_turno
FROM turnos_funcionarios
WHERE ativo = TRUE;

-- Card 5 Expandido (/funcionariospopu-2): area, nome, turno, IP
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

-- Tabela principal: prontuário, nome, chegada, espera, situação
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

-- Card lateral 1: salas de triagem em uso
SELECT nome_sala, status
FROM salas_triagem
WHERE status = 'Em uso'
ORDER BY nome_sala ASC;

-- Card lateral 2: médicos(as) disponíveis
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

-- Card lateral 3: total de pacientes
SELECT COUNT(*) AS total_pacientes
FROM atendimentos;

-- Atualização do dashboard: atualiza a situação do paciente na triagem
UPDATE atendimentos
SET status = 'Em triagem',
    data_hora_atualizacao = '2026-12-01 18:00:00'
WHERE id_atendimento = 102;
