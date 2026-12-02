USE triagem_hospital;

-- =========================================================================
-- 2.1 DADOS DE EXEMPLO DA FILA DE ATENDIMENTO (DML)
-- =========================================================================

-- Alas de destino usadas na fila (entram depois das 5 de funcionarios_e_alas.sql)
INSERT INTO alas_hospital (divisao) VALUES
('Clínica Médica'),
('Ortopedia'),
('Emergência');

-- Situação dos atendimentos na fila após classificação e encaminhamento
-- IDs das alas: 1 = Pronto-Socorro | 6 = Clínica Médica | 7 = Ortopedia | 8 = Emergência
UPDATE atendimentos
SET id_ala = 6,
    tempo_espera_min = 15,
    status = 'Em espera',
    data_hora_atualizacao = '2026-12-01 16:26:00'
WHERE id_atendimento = 101;

UPDATE atendimentos
SET id_ala = 7,
    tempo_espera_min = 20,
    status = 'Encaminhado',
    data_hora_atualizacao = '2026-12-01 17:22:00'
WHERE id_atendimento = 103;

UPDATE atendimentos
SET id_ala = 6,
    tempo_espera_min = 10,
    status = 'Em espera',
    data_hora_atualizacao = '2026-12-01 17:52:00'
WHERE id_atendimento = 104;

UPDATE atendimentos
SET id_ala = 6,
    tempo_espera_min = 15,
    status = 'Em atendimento',
    data_hora_atualizacao = '2026-12-01 15:38:00'
WHERE id_atendimento = 106;

-- Novo atendimento que ainda aguarda triagem (paciente 7 de cadastro_dos_pacientes.sql)
-- Sem triagem, ainda não tem ala definida (id_ala fica NULL)
INSERT INTO atendimentos (id_atendimento, id_pacientes, id_funcionario, data_hora_chegada, forma_chegada, possui_acompanhante, nome_acompanhante, status, id_ala, tempo_espera_min, data_hora_atualizacao) VALUES
(107, 7, 3, '2026-12-01 16:40:00', 'Própria', FALSE, NULL, 'Aguardando', NULL, 30, '2026-12-01 17:10:00');

-- =========================================================================
-- 2.2 CONSULTAS DA FILA DE ATENDIMENTO (/fila-de-atendimento) (DQL)
-- =========================================================================

-- Card 1: Em triagem
SELECT COUNT(*) AS em_triagem
FROM atendimentos
WHERE status = 'Em triagem';

-- Card 2: Encaminhados
SELECT COUNT(*) AS encaminhados
FROM atendimentos
WHERE status = 'Encaminhado';

-- Card 3: Em espera
SELECT COUNT(*) AS em_espera
FROM atendimentos
WHERE status = 'Em espera';

-- Card 4: Em atendimento
SELECT COUNT(*) AS em_atendimento
FROM atendimentos
WHERE status = 'Em atendimento';

-- Card 5: Tempo de espera médio
SELECT AVG(tempo_espera_min) AS tempo_espera_medio
FROM atendimentos
WHERE status = 'Em espera';

-- Tabela principal: Prontuário, Nome, Ala hospitalar, Status, Nível de risco (por COR)
SELECT
    p.numero_carteirinha AS prontuario,
    p.nome AS nome,
    al.divisao AS ala_hospitalar,
    a.status AS status,
    nr.cor AS nivel_risco
FROM atendimentos a
INNER JOIN pacientes p ON a.id_pacientes = p.id_pacientes
INNER JOIN alas_hospital al ON a.id_ala = al.id_ala
INNER JOIN triagens t ON a.id_atendimento = t.id_atendimento
INNER JOIN classificacoes_risco cr ON t.id_triagem = cr.id_triagem
INNER JOIN niveis_risco nr ON cr.id_nivel_confirmado = nr.id_nivel_risco
WHERE a.status IN ('Em espera', 'Em atendimento', 'Encaminhado', 'Em triagem')
ORDER BY nr.prioridade ASC, a.tempo_espera_min DESC;

-- Rodapé: Atualizado por último em
SELECT MAX(data_hora_atualizacao) AS atualizado_por_ultimo_em
FROM atendimentos;

-- Rodapé: Legenda status por cor (Verde/Amarelo/Vermelho = em espera; Azul = em atendimento)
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
-- 2.3 PAINEL ADICIONAR/ALTERAR PACIENTE (/adicionaralterar-paciente) (DQL e DML)
-- =========================================================================

-- Carrega os dados do paciente selecionado no painel de edição
SELECT
    p.numero_carteirinha AS prontuario,
    p.nome AS nome,
    al.divisao AS ala_hospitalar,
    a.status AS status,
    nr.cor AS nivel_risco
FROM atendimentos a
INNER JOIN pacientes p ON a.id_pacientes = p.id_pacientes
INNER JOIN alas_hospital al ON a.id_ala = al.id_ala
INNER JOIN triagens t ON a.id_atendimento = t.id_atendimento
INNER JOIN classificacoes_risco cr ON t.id_triagem = cr.id_triagem
INNER JOIN niveis_risco nr ON cr.id_nivel_confirmado = nr.id_nivel_risco
WHERE a.id_atendimento = 104;

-- Botão "Atualizar": altera ala hospitalar e status do paciente na fila
UPDATE atendimentos
SET id_ala = 6,
    status = 'Em atendimento',
    data_hora_atualizacao = '2026-12-01 18:00:00'
WHERE id_atendimento = 104;

-- Botão "Atualizar": altera a cor do nível de urgência (ex.: Laranja 2 -> Amarelo 3)
UPDATE classificacoes_risco
SET id_nivel_confirmado = 3,
    justificativa_alteracao = 'Sangramento controlado no curativo inicial'
WHERE id_classificacao = 2;
