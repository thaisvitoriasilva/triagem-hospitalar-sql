-- =========================================
-- ARQUIVO: ATENDIMENTO E TRIAGEM (telas 6, 7 e 8)
-- Registra a chegada do paciente ao pronto-socorro (atendimentos),
-- a avaliação da enfermagem (triagens, sintomas, medicamentos em uso),
-- as comorbidades do paciente e os sinais vitais medidos na triagem.
-- As alergias usam a coluna "alergias" que já existe em pacientes.
-- Depende de: cadastro_dos_pacientes.sql e funcionarios_e_alas.sql
-- É usado por: classificação de risco e encaminhamento.
-- =========================================

-- =========================================
-- TELA 6 - NOVO ATENDIMENTO
-- =========================================

CREATE TABLE atendimentos (
    id_atendimento INT AUTO_INCREMENT PRIMARY KEY,
    id_pacientes INT NOT NULL,
    id_funcionario INT NOT NULL,
    data_hora_chegada DATETIME DEFAULT CURRENT_TIMESTAMP,
    forma_chegada VARCHAR(30) NOT NULL CHECK (forma_chegada IN ('Própria', 'SAMU', 'Bombeiros', 'Transferência', 'Outro')),
    possui_acompanhante BOOLEAN DEFAULT FALSE,
    nome_acompanhante VARCHAR(100),
    status VARCHAR(30) DEFAULT 'Aguardando' CHECK (status IN ('Aguardando', 'Em triagem', 'Em espera', 'Encaminhado', 'Em atendimento', 'Finalizado')),
    FOREIGN KEY (id_pacientes) REFERENCES pacientes(id_pacientes),
    FOREIGN KEY (id_funcionario) REFERENCES funcionarios(id_funcionario)
);

-- =========================================
-- TELA 7 - TRIAGEM: QUEIXA E HISTÓRICO
-- =========================================

CREATE TABLE triagens (
    id_triagem INT AUTO_INCREMENT PRIMARY KEY,
    id_atendimento INT NOT NULL UNIQUE,
    id_funcionario INT NOT NULL,
    queixa_principal TEXT NOT NULL,
    inicio_sintomas VARCHAR(50),
    data_hora_triagem DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (id_atendimento) REFERENCES atendimentos(id_atendimento),
    FOREIGN KEY (id_funcionario) REFERENCES funcionarios(id_funcionario)
);

CREATE TABLE triagem_sintomas (
    id_triagem_sintoma INT AUTO_INCREMENT PRIMARY KEY,
    id_triagem INT NOT NULL,
    sintoma VARCHAR(100) NOT NULL,
    FOREIGN KEY (id_triagem) REFERENCES triagens(id_triagem)
);

-- Comorbidades pertencem ao paciente (valem para todas as visitas)
CREATE TABLE comorbidades (
    id_comorbidade INT AUTO_INCREMENT PRIMARY KEY,
    id_pacientes INT NOT NULL,
    nome VARCHAR(100) NOT NULL,
    data_registro DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (id_pacientes) REFERENCES pacientes(id_pacientes)
);

-- Medicamentos em uso podem mudar a cada visita, por isso ficam ligados à triagem
CREATE TABLE medicamentos_uso (
    id_medicamento_uso INT AUTO_INCREMENT PRIMARY KEY,
    id_triagem INT NOT NULL,
    nome_medicamento VARCHAR(100) NOT NULL,
    dose VARCHAR(50),
    frequencia VARCHAR(50),
    FOREIGN KEY (id_triagem) REFERENCES triagens(id_triagem)
);

-- =========================================
-- TELA 8 - TRIAGEM: SINAIS VITAIS
-- =========================================

CREATE TABLE sinais_vitais (
    id_sinais_vitais INT AUTO_INCREMENT PRIMARY KEY,
    id_triagem INT NOT NULL,
    pressao_sistolica INT NOT NULL CHECK (pressao_sistolica > 0),
    pressao_diastolica INT NOT NULL CHECK (pressao_diastolica > 0),
    frequencia_cardiaca INT NOT NULL CHECK (frequencia_cardiaca > 0),
    temperatura DECIMAL(4,1) NOT NULL,
    spo2 INT NOT NULL CHECK (spo2 >= 0 AND spo2 <= 100),
    glicemia INT CHECK (glicemia > 0),
    dor INT NOT NULL CHECK (dor >= 0 AND dor <= 10),
    data_hora_medicao DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (id_triagem) REFERENCES triagens(id_triagem)
);

-- =========================================
-- DADOS DE EXEMPLO
-- Paciente do protótipo no Figma: João Silva, 42 anos, Atendimento #104.
-- Ele entra como paciente 51, depois dos 50 de cadastro_dos_pacientes.sql.
-- Funcionários usados (funcionarios_e_alas.sql, Pronto-Socorro):
-- 1 Ana Beatriz Silva e 3 Mariana Costa Oliveira (enfermeiras)
-- =========================================

INSERT INTO pacientes (nome, numero_carteirinha, cpf, data_nascimento, sexo, email_paciente, telefone, tipo_sanguineo, alergias) VALUES
('João Silva', '10.4104.42', '999.888.777-04', '1984-03-15', 'M', 'joao.silva@email.com', '(19) 98111-0104', 'A+', 'Dipirona');

INSERT INTO atendimentos (id_atendimento, id_pacientes, id_funcionario, data_hora_chegada, forma_chegada, possui_acompanhante, nome_acompanhante, status) VALUES
(101, 2, 3, '2026-12-01 16:10:00', 'Própria', TRUE, 'Cláudia Mendes', 'Em espera'),
(102, 3, 3, '2026-12-01 16:40:00', 'Própria', FALSE, NULL, 'Aguardando'),
(103, 5, 3, '2026-12-01 17:05:00', 'Bombeiros', FALSE, NULL, 'Encaminhado'),
(104, 51, 3, '2026-12-01 17:30:00', 'SAMU', FALSE, NULL, 'Aguardando'),
(105, 6, 3, '2026-12-01 17:50:00', 'Própria', TRUE, 'Luciana Rocha', 'Em triagem'),
(106, 1, 3, '2026-12-01 15:20:00', 'Transferência', TRUE, 'Roberto Silva Júnior', 'Em atendimento');

INSERT INTO triagens (id_atendimento, id_funcionario, queixa_principal, inicio_sintomas, data_hora_triagem) VALUES
(101, 1, 'Dor abdominal intensa', 'Desde a manhã', '2026-12-01 16:20:00'),
(103, 1, 'Corte profundo na mão', 'Há 30 minutos', '2026-12-01 17:15:00'),
(104, 3, 'Dor no peito', 'Há 2 horas', '2026-12-01 17:45:00'),
(106, 3, 'Febre alta e tosse', 'Há 3 dias', '2026-12-01 15:30:00');

INSERT INTO triagem_sintomas (id_triagem, sintoma) VALUES
(1, 'Dor abdominal'),
(1, 'Náusea'),
(2, 'Sangramento'),
(3, 'Dor no peito'),
(3, 'Falta de ar'),
(4, 'Febre'),
(4, 'Tosse');

INSERT INTO comorbidades (id_pacientes, nome) VALUES
(51, 'Hipertensão'),
(1, 'Diabetes tipo 2'),
(1, 'Hipertensão');

INSERT INTO medicamentos_uso (id_triagem, nome_medicamento, dose, frequencia) VALUES
(3, 'Losartana', '50 mg', '1 vez ao dia'),
(4, 'Metformina', '850 mg', '2 vezes ao dia');

INSERT INTO sinais_vitais (id_triagem, pressao_sistolica, pressao_diastolica, frequencia_cardiaca, temperatura, spo2, glicemia, dor) VALUES
(1, 130, 85, 96, 37.0, 98, 105, 7),
(2, 120, 80, 88, 36.6, 99, 92, 5),
(3, 150, 90, 108, 37.2, 94, 110, 8),
(4, 140, 88, 102, 39.1, 93, 180, 3);

-- Depois da triagem e da classificação, o João passa a esperar o atendimento médico
UPDATE atendimentos
SET status = 'Em espera'
WHERE id_atendimento = 104;

-- =========================================
-- CONSULTAS PARA DEMONSTRAÇÃO (telas 6, 7 e 8)
-- =========================================

-- 1. Faixa do paciente nas telas 7, 8 e 9: atendimento, paciente, enfermeira e sinais vitais
SELECT
    a.id_atendimento,
    p.nome AS paciente,
    a.data_hora_chegada,
    a.forma_chegada,
    f.nome_funcionario AS enfermeira,
    t.queixa_principal,
    p.alergias,
    sv.pressao_sistolica,
    sv.pressao_diastolica,
    sv.frequencia_cardiaca AS fc,
    sv.spo2,
    sv.dor
FROM atendimentos a
INNER JOIN pacientes p ON a.id_pacientes = p.id_pacientes
INNER JOIN triagens t ON t.id_atendimento = a.id_atendimento
INNER JOIN funcionarios f ON t.id_funcionario = f.id_funcionario
INNER JOIN sinais_vitais sv ON sv.id_triagem = t.id_triagem
WHERE a.id_atendimento = 104;

-- 2. Quantos pacientes há em cada etapa (aguardando, em triagem, em espera, em atendimento)
SELECT
    status,
    COUNT(*) AS total_pacientes
FROM atendimentos
GROUP BY status
ORDER BY total_pacientes DESC;

-- 3. Quem chegou e ainda não passou pela triagem, por ordem de chegada
SELECT
    a.id_atendimento,
    p.nome AS paciente,
    a.data_hora_chegada
FROM atendimentos a
INNER JOIN pacientes p ON a.id_pacientes = p.id_pacientes
LEFT JOIN triagens t ON t.id_atendimento = a.id_atendimento
WHERE t.id_triagem IS NULL
ORDER BY a.data_hora_chegada;

-- 4. Qual enfermeira fez a triagem de cada paciente
SELECT
    p.nome AS paciente,
    f.nome_funcionario AS enfermeira,
    t.data_hora_triagem
FROM triagens t
INNER JOIN atendimentos a ON t.id_atendimento = a.id_atendimento
INNER JOIN pacientes p ON a.id_pacientes = p.id_pacientes
INNER JOIN funcionarios f ON t.id_funcionario = f.id_funcionario
ORDER BY t.data_hora_triagem;

-- 5. Pacientes com sinal de alerta: saturação abaixo de 95% ou dor 7 ou mais
SELECT
    p.nome AS paciente,
    sv.spo2,
    sv.dor
FROM sinais_vitais sv
INNER JOIN triagens t ON sv.id_triagem = t.id_triagem
INNER JOIN atendimentos a ON t.id_atendimento = a.id_atendimento
INNER JOIN pacientes p ON a.id_pacientes = p.id_pacientes
WHERE sv.spo2 < 95 OR sv.dor >= 7
ORDER BY sv.dor DESC;

-- 6. Enfermeiras com mais de uma triagem no turno
SELECT
    f.nome_funcionario AS enfermeira,
    COUNT(t.id_triagem) AS total_triagens
FROM funcionarios f
INNER JOIN triagens t ON f.id_funcionario = t.id_funcionario
GROUP BY f.nome_funcionario
HAVING COUNT(t.id_triagem) > 1;

-- 7. Atendimentos por forma de chegada
SELECT
    forma_chegada,
    COUNT(*) AS total_atendimentos
FROM atendimentos
GROUP BY forma_chegada
ORDER BY total_atendimentos DESC;

-- 8. Histórico clínico do João: alergia e comorbidades
SELECT
    p.nome AS paciente,
    p.alergias,
    c.nome AS comorbidade
FROM pacientes p
LEFT JOIN comorbidades c ON c.id_pacientes = p.id_pacientes
WHERE p.id_pacientes = 51;
