-- Nesse arquivo estão concentradas as informações dos funcionários, alas hospitalares
-- e quem está responsável por cada uma delas. No Figma, apenas o enfermeiro atribui
-- funcionários à ala. As alas já são inerentes ao sistema.

CREATE TABLE funcionarios (
    id_funcionario INT PRIMARY KEY AUTO_INCREMENT,
    nome_funcionario VARCHAR(100) NOT NULL,
    num_registro INT NOT NULL UNIQUE,
    cargo VARCHAR(15) NOT NULL
);

CREATE TABLE alas_hospital (
    id_ala INT PRIMARY KEY AUTO_INCREMENT,
    divisao VARCHAR(20) NOT NULL UNIQUE
);

CREATE TABLE divisao_trabalho (
    id_divisao INT PRIMARY KEY AUTO_INCREMENT,
    divisao VARCHAR(20) NOT NULL,
    funcionario_resp INT NOT NULL,
    UNIQUE (divisao, funcionario_resp),
    FOREIGN KEY (divisao) REFERENCES alas_hospital (divisao),
    FOREIGN KEY (funcionario_resp) REFERENCES funcionarios (id_funcionario)
);

INSERT INTO funcionarios (nome_funcionario, num_registro, cargo) VALUES
('Ana Beatriz Silva', 1001, 'Enfermeira'),
('Carlos Eduardo Mendes', 1002, 'Doutor'),
('Mariana Costa Oliveira', 1003, 'Enfermeira'),
('João Pedro Santos', 1004, 'Doutor'),
('Fernanda Lima Souza', 1005, 'Enfermeira'),
('Ricardo Almeida Rocha', 1006, 'Doutor'),
('Juliana Martins Pereira', 1007, 'Enfermeira'),
('Lucas Gabriel Ferreira', 1008, 'Doutor'),
('Camila Rodrigues Alves', 1009, 'Enfermeira'),
('Rafael Gomes Barbosa', 1010, 'Doutor'),
('Patrícia Nunes Ribeiro', 1011, 'Enfermeira'),
('Bruno Carvalho Dias', 1012, 'Doutor'),
('Letícia Araújo Monteiro', 1013, 'Enfermeira'),
('Gustavo Henrique Castro', 1014, 'Doutor'),
('Amanda Correia Pinto', 1015, 'Enfermeira'),
('Rodrigo Teixeira Cunha', 1016, 'Doutor'),
('Beatriz Moura Cardoso', 1017, 'Enfermeira'),
('Tiago Moreira Freitas', 1018, 'Doutor'),
('Larissa Vieira Lopes', 1019, 'Enfermeira'),
('Felipe Azevedo Nogueira', 1020, 'Doutor');

INSERT INTO alas_hospital (divisao) VALUES
('Pronto-Socorro'),
('UTI Geral'),
('Pediatria'),
('Cardiologia'),
('Centro Cirúrgico');

INSERT INTO divisao_trabalho (divisao, funcionario_resp) VALUES
('Pronto-Socorro', 1),
('Pronto-Socorro', 2),
('Pronto-Socorro', 3),
('Pronto-Socorro', 4),

('UTI Geral', 5),
('UTI Geral', 6),
('UTI Geral', 7),
('UTI Geral', 8),

('Pediatria', 9),
('Pediatria', 10),
('Pediatria', 11),
('Pediatria', 12),

('Cardiologia', 13),
('Cardiologia', 14),
('Cardiologia', 15),
('Cardiologia', 16),

('Centro Cirúrgico', 17),
('Centro Cirúrgico', 18),
('Centro Cirúrgico', 19),
('Centro Cirúrgico', 20);
