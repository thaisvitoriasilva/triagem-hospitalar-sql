-- =========================================
-- ARQUIVO: CLASSIFICAÇÃO DE RISCO, ENCAMINHAMENTO E AUDITORIA (telas 9 e 11)
-- Registra os níveis de risco (Protocolo de Manchester), os setores de destino,
-- a classificação confirmada na triagem, o encaminhamento do paciente e os
-- logs de auditoria, consultas a prontuários, exportações (LGPD) e alertas.
-- Depende de: cadastro_dos_pacientes.sql, funcionarios_e_alas.sql e triagem_atendimento.sql
-- =========================================

USE triagem_hospital;

-- =========================================
-- TELA 9 - CLASSIFICAÇÃO DE RISCO E ENCAMINHAMENTO
-- =========================================

CREATE TABLE niveis_risco (
    id_nivel_risco INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(50) NOT NULL UNIQUE,
    cor VARCHAR(20) NOT NULL UNIQUE,
    cor_hex VARCHAR(7) NOT NULL,
    prioridade INT NOT NULL UNIQUE CHECK (prioridade >= 1 AND prioridade <= 5),
    tempo_max_espera_min INT NOT NULL CHECK (tempo_max_espera_min >= 0)
);

CREATE TABLE setores (
    id_setor INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL UNIQUE,
    descricao VARCHAR(255),
    ativo BOOLEAN DEFAULT TRUE
);

CREATE TABLE classificacoes_risco (
    id_classificacao INT AUTO_INCREMENT PRIMARY KEY,
    id_triagem INT NOT NULL,
    id_nivel_sugerido INT NOT NULL,
    id_nivel_confirmado INT NOT NULL,
    id_funcionario INT NOT NULL,
    justificativa_alteracao TEXT,
    data_hora_classificacao DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (id_triagem) REFERENCES triagens(id_triagem),
    FOREIGN KEY (id_nivel_sugerido) REFERENCES niveis_risco(id_nivel_risco),
    FOREIGN KEY (id_nivel_confirmado) REFERENCES niveis_risco(id_nivel_risco),
    FOREIGN KEY (id_funcionario) REFERENCES funcionarios(id_funcionario)
);

CREATE TABLE encaminhamento (
    id_encaminhamento INT AUTO_INCREMENT PRIMARY KEY,
    id_atendimento INT NOT NULL,
    id_classificacao INT NOT NULL,
    id_setor_destino INT NOT NULL,
    id_funcionario INT NOT NULL,
    observacoes TEXT,
    status VARCHAR(30) DEFAULT 'Encaminhado',
    data_hora_encaminhamento DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (id_atendimento) REFERENCES atendimentos(id_atendimento),
    FOREIGN KEY (id_classificacao) REFERENCES classificacoes_risco(id_classificacao),
    FOREIGN KEY (id_setor_destino) REFERENCES setores(id_setor),
    FOREIGN KEY (id_funcionario) REFERENCES funcionarios(id_funcionario)
);

-- =========================================
-- TELA 11 - PAINEL DE AUDITORIA E LGPD
-- =========================================

CREATE TABLE log_auditoria (
    id_log_auditoria INT AUTO_INCREMENT PRIMARY KEY,
    id_funcionario INT NOT NULL,
    tabela_afetada VARCHAR(100) NOT NULL,
    id_registro_afetado INT NOT NULL,
    acao VARCHAR(20) NOT NULL,
    dados_anteriores TEXT,
    dados_novos TEXT,
    ip_origem VARCHAR(45),
    data_hora DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (id_funcionario) REFERENCES funcionarios(id_funcionario)
);

CREATE TABLE log_consulta_prontuario (
    id_log_consulta INT AUTO_INCREMENT PRIMARY KEY,
    id_funcionario INT NOT NULL,
    id_pacientes INT NOT NULL,
    tela_acessada VARCHAR(100) NOT NULL,
    motivo_acesso VARCHAR(255),
    ip_origem VARCHAR(45),
    data_hora DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (id_funcionario) REFERENCES funcionarios(id_funcionario),
    FOREIGN KEY (id_pacientes) REFERENCES pacientes(id_pacientes)
);

CREATE TABLE log_exportacao_dados (
    id_log_exportacao INT AUTO_INCREMENT PRIMARY KEY,
    id_funcionario INT NOT NULL,
    id_pacientes INT NOT NULL,
    tipo_documento VARCHAR(50) NOT NULL,
    formato VARCHAR(10) NOT NULL,
    motivo VARCHAR(255),
    ip_origem VARCHAR(45),
    data_hora DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (id_funcionario) REFERENCES funcionarios(id_funcionario),
    FOREIGN KEY (id_pacientes) REFERENCES pacientes(id_pacientes)
);

CREATE TABLE alertas_auditoria (
    id_alerta INT AUTO_INCREMENT PRIMARY KEY,
    id_log_auditoria INT NOT NULL,
    tipo_alerta VARCHAR(100) NOT NULL,
    nivel_criticidade VARCHAR(20) NOT NULL,
    descricao TEXT,
    status VARCHAR(20) DEFAULT 'Pendente',
    data_hora DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (id_log_auditoria) REFERENCES log_auditoria(id_log_auditoria)
);

-- =========================================
-- DADOS INICIAIS E DE EXEMPLO
-- Triagens existentes (triagem_atendimento.sql):
--   1 = Atendimento 101 (Carlos Alberto Mendes, paciente 2)
--   2 = Atendimento 103 (Fernanda Lima Souza, paciente 5)
--   3 = Atendimento 104 (João Silva, paciente 51 — paciente do Figma)
--   4 = Atendimento 106 (Dalva Aparecida Silva, paciente 1)
-- Funcionários do Pronto-Socorro (funcionarios_e_alas.sql):
--   1 = Ana Beatriz Silva (Enfermeira)
--   3 = Mariana Costa Oliveira (Enfermeira)
-- =========================================

INSERT INTO niveis_risco (nome, cor, cor_hex, prioridade, tempo_max_espera_min) VALUES
('Emergência', 'Vermelho', '#DC2626', 1, 0),
('Muito Urgente', 'Laranja', '#EA580C', 2, 10),
('Urgente', 'Amarelo', '#EAB308', 3, 60),
('Pouco Urgente', 'Verde', '#16A34A', 4, 120),
('Não Urgente', 'Azul', '#2563EB', 5, 240);

INSERT INTO setores (nome, descricao, ativo) VALUES
('Sala Vermelha', 'Atendimento imediato de emergência e estabilização', TRUE),
('Consultório Clínico', 'Atendimento médico clínico geral', TRUE),
('Ortopedia', 'Atendimento de traumas e lesões ortopédicas', TRUE),
('Pediatria', 'Atendimento emergencial e clínico infantil', TRUE),
('Sala de Medicação', 'Administração de medicamentos e hidratação', TRUE),
('Observação', 'Monitoramento contínuo de curto prazo', TRUE);

INSERT INTO classificacoes_risco (id_triagem, id_nivel_sugerido, id_nivel_confirmado, id_funcionario, justificativa_alteracao, data_hora_classificacao) VALUES
(1, 3, 3, 1, NULL, '2026-12-01 16:25:00'),
(2, 2, 3, 1, 'Sangramento controlado no curativo inicial', '2026-12-01 17:20:00'),
(3, 2, 2, 3, NULL, '2026-12-01 17:50:00'),
(4, 3, 3, 3, NULL, '2026-12-01 15:35:00');

INSERT INTO encaminhamento (id_atendimento, id_classificacao, id_setor_destino, id_funcionario, observacoes, status, data_hora_encaminhamento) VALUES
(101, 1, 2, 1, 'Avaliação clínica para dor abdominal', 'Recebido', '2026-12-01 16:26:00'),
(103, 2, 3, 1, 'Encaminhada para sutura e avaliação ortopédica', 'Encaminhado', '2026-12-01 17:22:00'),
(104, 3, 2, 3, 'Prioridade alta devido a dor torácica e SpO2 em 94%', 'Encaminhado', '2026-12-01 17:52:00'),
(106, 4, 5, 3, 'Medicação antitérmica e observação', 'Recebido', '2026-12-01 15:38:00');

INSERT INTO log_auditoria (id_funcionario, tabela_afetada, id_registro_afetado, acao, dados_anteriores, dados_novos, ip_origem, data_hora) VALUES
(1, 'pacientes', 51, 'INSERT', NULL, 'nome: João Silva | cpf: 999.888.777-04', '192.168.1.08', '2026-12-01 17:28:00'),
(3, 'classificacoes_risco', 3, 'INSERT', NULL, 'id_triagem: 3 | nivel_confirmado: Laranja', '192.168.1.14', '2026-12-01 17:50:00'),
(1, 'classificacoes_risco', 2, 'UPDATE', 'nivel_confirmado: Laranja', 'nivel_confirmado: Amarelo', '192.168.1.14', '2026-12-01 17:21:00'),
(3, 'encaminhamento', 3, 'INSERT', NULL, 'id_atendimento: 104 | setor: Consultório Clínico', '192.168.1.14', '2026-12-01 17:52:00');

INSERT INTO log_consulta_prontuario (id_funcionario, id_pacientes, tela_acessada, motivo_acesso, ip_origem, data_hora) VALUES
(3, 51, 'Triagem: Sinais Vitais', 'Avaliação inicial do atendimento #104', '192.168.1.14', '2026-12-01 17:45:00'),
(1, 5, 'Histórico do Paciente', 'Conferência de alergias antes do encaminhamento', '192.168.1.08', '2026-12-01 17:16:00'),
(2, 51, 'Encaminhamento', 'Revisão de sinais vitais no consultório', '192.168.1.21', '2026-12-01 17:55:00');

INSERT INTO log_exportacao_dados (id_funcionario, id_pacientes, tipo_documento, formato, motivo, ip_origem, data_hora) VALUES
(3, 51, 'Guia de Encaminhamento', 'PDF', 'Encaminhamento para Consultório Clínico', '192.168.1.14', '2026-12-01 17:53:00'),
(1, 1, 'Relatório de Triagem', 'PDF', 'Solicitação do titular (LGPD)', '192.168.1.08', '2026-12-01 16:00:00');

INSERT INTO alertas_auditoria (id_log_auditoria, tipo_alerta, nivel_criticidade, descricao, status, data_hora) VALUES
(3, 'Alteração de risco', 'Alto', 'Classificação alterada de Laranja para Amarelo no atendimento #103', 'Pendente', '2026-12-01 17:21:30'),
(1, 'Acesso em massa a prontuários', 'Crítico', 'Múltiplas consultas seguidas em intervalo curto pelo mesmo terminal', 'Pendente', '2026-12-01 17:58:00');

-- =========================================
-- CONSULTAS PARA AS TELAS DE CLASSIFICAÇÃO E AUDITORIA
-- =========================================

-- 1. Listar encaminhamentos com paciente, setor de destino, nível de risco e enfermeira responsável
SELECT
    e.id_encaminhamento,
    e.id_atendimento,
    p.nome AS paciente,
    s.nome AS setor_destino,
    nr.nome AS nivel_risco,
    nr.cor,
    f.nome_funcionario AS responsavel,
    e.status,
    e.data_hora_encaminhamento
FROM encaminhamento e
INNER JOIN atendimentos a ON e.id_atendimento = a.id_atendimento
INNER JOIN pacientes p ON a.id_pacientes = p.id_pacientes
INNER JOIN setores s ON e.id_setor_destino = s.id_setor
INNER JOIN classificacoes_risco cr ON e.id_classificacao = cr.id_classificacao
INNER JOIN niveis_risco nr ON cr.id_nivel_confirmado = nr.id_nivel_risco
INNER JOIN funcionarios f ON e.id_funcionario = f.id_funcionario
ORDER BY nr.prioridade ASC, e.data_hora_encaminhamento ASC;

-- 2. Quantidade de classificações por nível de risco
SELECT
    nr.nome AS classificacao,
    nr.cor,
    COUNT(cr.id_classificacao) AS total_classificacoes
FROM niveis_risco nr
LEFT JOIN classificacoes_risco cr ON nr.id_nivel_risco = cr.id_nivel_confirmado
GROUP BY nr.id_nivel_risco, nr.nome, nr.cor, nr.prioridade
ORDER BY nr.prioridade;

-- 3. Logs de auditoria e alertas vinculados (Painel de Auditoria)
SELECT
    l.id_log_auditoria,
    f.nome_funcionario AS funcionario,
    l.tabela_afetada,
    l.id_registro_afetado,
    l.acao,
    l.data_hora,
    a.tipo_alerta,
    a.nivel_criticidade,
    a.status AS status_alerta
FROM log_auditoria l
INNER JOIN funcionarios f ON l.id_funcionario = f.id_funcionario
LEFT JOIN alertas_auditoria a ON l.id_log_auditoria = a.id_log_auditoria
ORDER BY l.data_hora DESC;

-- 4. Consultas de prontuário por paciente (LGPD)
SELECT
    lcp.data_hora,
    f.nome_funcionario AS funcionario,
    p.nome AS paciente,
    lcp.tela_acessada,
    lcp.motivo_acesso,
    lcp.ip_origem
FROM log_consulta_prontuario lcp
INNER JOIN funcionarios f ON lcp.id_funcionario = f.id_funcionario
INNER JOIN pacientes p ON lcp.id_pacientes = p.id_pacientes
ORDER BY lcp.data_hora DESC;

-- 5. Exportações de dados realizadas (LGPD)
SELECT
    led.data_hora,
    f.nome_funcionario AS funcionario,
    p.nome AS paciente,
    led.tipo_documento,
    led.formato,
    led.motivo
FROM log_exportacao_dados led
INNER JOIN funcionarios f ON led.id_funcionario = f.id_funcionario
INNER JOIN pacientes p ON led.id_pacientes = p.id_pacientes
ORDER BY led.data_hora DESC;
