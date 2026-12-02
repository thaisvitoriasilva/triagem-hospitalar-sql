-- As seguintes tabelas organizam os dados de cadastro dos pacientes na recepção, os planos de saúde e relacionar ambos, tendo no final a população das tabelas.

CREATE DATABASE IF NOT EXISTS triagem_hospital;
USE triagem_hospital;

CREATE TABLE pacientes (
    id_pacientes INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(100) NOT NULL,
    numero_carteirinha CHAR(6) NOT NULL,
    cpf VARCHAR(14) NOT NULL UNIQUE,
    data_nascimento DATE NOT NULL,
    sexo CHAR(1),
    email_paciente VARCHAR(100),
    telefone VARCHAR(20) NOT NULL,
    tipo_sanguineo VARCHAR(5),
    alergias VARCHAR(100)
);

CREATE TABLE contatos_emergencia (
    id_contatos_emergencia INT PRIMARY KEY AUTO_INCREMENT,
    id_pacientes INT NOT NULL,
    nome VARCHAR(100) NOT NULL,
    cpf VARCHAR(14),
    data_nascimento DATE,
    sexo CHAR(1),
    parentesco VARCHAR(30) NOT NULL,
    telefone VARCHAR(20) NOT NULL,
    email VARCHAR(100),
    observacoes TEXT,
    FOREIGN KEY (id_pacientes) REFERENCES pacientes(id_pacientes)
);
CREATE TABLE planos_saude (
    id_planos_saude INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(50) NOT NULL UNIQUE,
    ativo BOOLEAN DEFAULT TRUE
);

CREATE TABLE pacientes_planos (
    id_pacientes_planos INT PRIMARY KEY AUTO_INCREMENT,
    id_pacientes INT NOT NULL,
    id_planos_saude INT NOT NULL,
    FOREIGN KEY (id_pacientes) REFERENCES pacientes(id_pacientes),
    FOREIGN KEY (id_planos_saude) REFERENCES planos_saude(id_planos_saude)
);

CREATE DATABASE IF NOT EXISTS triagem_hospital;
USE triagem_hospital;

CREATE TABLE pacientes (
    id_pacientes INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(100) NOT NULL,
    numero_carteirinha CHAR(10) NOT NULL UNIQUE,
    cpf VARCHAR(14) NOT NULL UNIQUE,
    data_nascimento DATE NOT NULL,
    sexo CHAR(1),
    email_paciente VARCHAR(100),
    telefone VARCHAR(20) NOT NULL,
    tipo_sanguineo VARCHAR(5),
    alergias VARCHAR(100)
);

CREATE TABLE contatos_emergencia (
    id_contatos_emergencia INT PRIMARY KEY AUTO_INCREMENT,
    id_pacientes INT NOT NULL,
    nome VARCHAR(100) NOT NULL,
    cpf VARCHAR(14),
    data_nascimento DATE,
    sexo CHAR(1),
    parentesco VARCHAR(30) NOT NULL,
    telefone VARCHAR(20) NOT NULL,
    email VARCHAR(100),
    observacoes TEXT,
    FOREIGN KEY (id_pacientes) REFERENCES pacientes(id_pacientes)
);

CREATE TABLE planos_saude (
    id_planos_saude INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(50) NOT NULL UNIQUE,
    ativo BOOLEAN DEFAULT TRUE
);

CREATE TABLE pacientes_planos (
    id_pacientes_planos INT PRIMARY KEY AUTO_INCREMENT,
    id_pacientes INT NOT NULL,
    id_planos_saude INT NOT NULL,
    FOREIGN KEY (id_pacientes) REFERENCES pacientes(id_pacientes),
    FOREIGN KEY (id_planos_saude) REFERENCES planos_saude(id_planos_saude)
);


INSERT INTO planos_saude (nome, ativo) VALUES
('Unimed', TRUE),
('Bradesco Saúde', TRUE),
('Amil', TRUE),
('SulAmérica', TRUE),
('NotreDame Intermédica', TRUE),
('Hapvida', TRUE),
('Porto Seguro Saúde', TRUE),
('Prevent Senior', TRUE);



INSERT INTO pacientes (nome, numero_carteirinha, cpf, data_nascimento, sexo, email_paciente, telefone, tipo_sanguineo, alergias) VALUES
('Dalva Aparecida Silva', '23.4521.45', '111.222.333-01', '1958-04-12', 'F', 'dalva.silva@email.com', '(11) 98765-4301', 'O+', 'Dipirona'),
('Carlos Alberto Mendes', '45.8912.34', '111.222.333-02', '1975-09-23', 'M', 'carlos.mendes@email.com', '(11) 98765-4302', 'A+', 'Nenhuma'),
('Mariana Costa Oliveira', '12.6734.89', '111.222.333-03', '1992-01-15', 'F', 'mariana.oliveira@email.com', '(11) 98765-4303', 'B+', 'Penicilina'),
('João Pedro Santos', '78.3490.12', '111.222.333-04', '1988-06-30', 'M', 'joao.santos@email.com', '(11) 98765-4304', 'O-', 'Nenhuma'),
('Fernanda Lima Souza', '34.9012.56', '111.222.333-05', '1995-11-08', 'F', 'fernanda.souza@email.com', '(11) 98765-4305', 'AB+', 'Ibuprofeno'),
('Ricardo Almeida Rocha', '56.1278.90', '111.222.333-06', '1969-03-19', 'M', 'ricardo.rocha@email.com', '(11) 98765-4306', 'A-', 'Nenhuma'),
('Juliana Martins Pereira', '89.4523.67', '111.222.333-07', '1983-07-25', 'F', 'juliana.pereira@email.com', '(11) 98765-4307', 'O+', 'Poeira e ácaros'),
('Lucas Gabriel Ferreira', '67.8901.23', '111.222.333-08', '2001-12-03', 'M', 'lucas.ferreira@email.com', '(11) 98765-4308', 'B-', 'Nenhuma'),
('Camila Rodrigues Alves', '90.2345.78', '111.222.333-09', '1990-05-14', 'F', 'camila.alves@email.com', '(11) 98765-4309', 'A+', 'Frutos do mar'),
('Rafael Gomes Barbosa', '14.5689.01', '111.222.333-10', '1981-08-29', 'M', 'rafael.barbosa@email.com', '(11) 98765-4310', 'O+', 'Nenhuma'),
('Patrícia Nunes Ribeiro', '25.6790.12', '111.222.333-11', '1977-02-11', 'F', 'patricia.ribeiro@email.com', '(11) 98765-4311', 'A+', 'Amoxicilina'),
('Bruno Carvalho Dias', '36.7801.23', '111.222.333-12', '1986-10-17', 'M', 'bruno.dias@email.com', '(11) 98765-4312', 'O-', 'Nenhuma'),
('Letícia Araújo Monteiro', '47.8912.34', '111.222.333-13', '1998-04-22', 'F', 'leticia.monteiro@email.com', '(11) 98765-4313', 'B+', 'Látex'),
('Gustavo Henrique Castro', '58.9023.45', '111.222.333-14', '1972-11-30', 'M', 'gustavo.castro@email.com', '(11) 98765-4314', 'AB-', 'Nenhuma'),
('Amanda Correia Pinto', '69.0134.56', '111.222.333-15', '1994-06-09', 'F', 'amanda.pinto@email.com', '(11) 98765-4315', 'O+', 'Corante tartrazina'),
('Rodrigo Teixeira Cunha', '70.1245.67', '111.222.333-16', '1984-09-05', 'M', 'rodrigo.cunha@email.com', '(11) 98765-4316', 'A+', 'Nenhuma'),
('Beatriz Moura Cardoso', '81.2356.78', '111.222.333-17', '2003-01-28', 'F', 'beatriz.cardoso@email.com', '(11) 98765-4317', 'O+', 'Pólen'),
('Tiago Moreira Freitas', '92.3467.89', '111.222.333-18', '1979-07-13', 'M', 'tiago.freitas@email.com', '(11) 98765-4318', 'B+', 'Nenhuma'),
('Larissa Vieira Lopes', '13.4578.90', '111.222.333-19', '1991-03-27', 'F', 'larissa.lopes@email.com', '(11) 98765-4319', 'A-', 'AAS (Aspirina)'),
('Felipe Azevedo Nogueira', '24.5689.01', '111.222.333-20', '1987-12-19', 'M', 'felipe.nogueira@email.com', '(11) 98765-4320', 'O+', 'Nenhuma'),
('Sônia Regina Baptista', '35.6790.21', '222.333.444-21', '1962-08-04', 'F', 'sonia.baptista@email.com', '(19) 99123-4521', 'A+', 'Sulfa'),
('Antônio Carlos Vasconcelos', '46.7801.32', '222.333.444-22', '1955-05-16', 'M', NULL, '(19) 99123-4522', 'O-', 'Nenhuma'),
('Renata Cristina Farias', '57.8912.43', '222.333.444-23', '1989-10-02', 'F', 'renata.farias@email.com', '(19) 99123-4523', 'B+', 'Amendoim'),
('Marcelo Augusto Prado', '68.9023.54', '222.333.444-24', '1974-02-24', 'M', 'marcelo.prado@email.com', '(19) 99123-4524', 'A+', 'Nenhuma'),
('Vanessa Soares Duarte', '79.0134.65', '222.333.444-25', '1996-07-18', 'F', 'vanessa.duarte@email.com', '(19) 99123-4525', 'O+', 'Dipirona'),
('Eduardo Henrique Rezende', '80.1245.76', '222.333.444-26', '1982-11-11', 'M', 'eduardo.rezende@email.com', '(19) 99123-4526', 'AB+', 'Nenhuma'),
('Tatiane Aparecida Ramos', '91.2356.87', '222.333.444-27', '1985-04-07', 'F', 'tatiane.ramos@email.com', '(19) 99123-4527', 'A-', 'Picada de inseto'),
('André Luiz Cavalcanti', '15.3467.98', '222.333.444-28', '1970-09-29', 'M', 'andre.cavalcanti@email.com', '(19) 99123-4528', 'O+', 'Nenhuma'),
('Priscila Helena Guedes', '26.4578.09', '222.333.444-29', '1993-01-21', 'F', 'priscila.guedes@email.com', '(19) 99123-4529', 'B-', 'Lactose'),
('Diego Fernando Machado', '37.5689.10', '222.333.444-30', '1999-06-14', 'M', 'diego.machado@email.com', '(19) 99123-4530', 'O+', 'Nenhuma'),
('Helena Maria Andrade', '48.6790.31', '333.444.555-31', '1950-12-25', 'F', NULL, '(21) 98234-5631', 'A+', 'Iodo'),
('Jorge Luís Santana', '59.7801.42', '333.444.555-32', '1965-03-08', 'M', 'jorge.santana@email.com', '(21) 98234-5632', 'O+', 'Nenhuma'),
('Sabrina Alves Pacheco', '60.8912.53', '333.444.555-33', '1997-08-19', 'F', 'sabrina.pacheco@email.com', '(21) 98234-5633', 'B+', 'Penicilina'),
('Vinícius Oliveira Borges', '71.9023.64', '333.444.555-34', '2004-05-03', 'M', 'vinicius.borges@email.com', '(21) 98234-5634', 'A+', 'Nenhuma'),
('Daniela Ribeiro Tavares', '82.0134.75', '333.444.555-35', '1980-10-28', 'F', 'daniela.tavares@email.com', '(21) 98234-5635', 'O-', 'Anti-inflamatórios'),
('Fábio Júnior Siqueira', '93.1245.86', '333.444.555-36', '1976-01-12', 'M', 'fabio.siqueira@email.com', '(21) 98234-5636', 'AB+', 'Nenhuma'),
('Isabela Cristina Peixoto', '16.2356.97', '333.444.555-37', '2000-07-06', 'F', 'isabela.peixoto@email.com', '(21) 98234-5637', 'O+', 'Camarão'),
('Leonardo Silva Torres', '27.3467.08', '333.444.555-38', '1991-11-22', 'M', 'leonardo.torres@email.com', '(21) 98234-5638', 'A+', 'Nenhuma'),
('Natália Fernandes Braga', '38.4578.19', '333.444.555-39', '1988-04-15', 'F', 'natalia.braga@email.com', '(21) 98234-5639', 'B+', 'Poeira'),
('Alexandre Costa Pinheiro', '49.5689.20', '333.444.555-40', '1968-09-01', 'M', 'alexandre.pinheiro@email.com', '(21) 98234-5640', 'O+', 'Nenhuma'),
('Vera Lúcia Miranda', '51.6790.41', '444.555.666-41', '1959-02-17', 'F', NULL, '(31) 97345-6741', 'A-', 'Dipirona'),
('Maurício Gomes Leal', '62.7801.52', '444.555.666-42', '1973-06-26', 'M', 'mauricio.leal@email.com', '(31) 97345-6742', 'O+', 'Nenhuma'),
('Carolina Martins Amaral', '73.8912.63', '444.555.666-43', '1995-12-09', 'F', 'carolina.amaral@email.com', '(31) 97345-6743', 'AB-', 'Glúten'),
('Gabriel Henrique Fonseca', '84.9023.74', '444.555.666-44', '2002-03-31', 'M', 'gabriel.fonseca@email.com', '(31) 97345-6744', 'B+', 'Nenhuma'),
('Aline Souza Barreto', '95.0134.85', '444.555.666-45', '1989-08-14', 'F', 'aline.barreto@email.com', '(31) 97345-6745', 'O+', 'Nimesulida'),
('Sérgio Ricardo Campos', '17.1245.96', '444.555.666-46', '1964-05-20', 'M', 'sergio.campos@email.com', '(31) 97345-6746', 'A+', 'Nenhuma'),
('Mônica Regina Figueiredo', '28.2356.07', '444.555.666-47', '1978-10-10', 'F', 'monica.figueiredo@email.com', '(31) 97345-6747', 'O-', 'Látex'),
('Henrique Alves Queiroz', '39.3467.18', '444.555.666-48', '1993-04-04', 'M', 'henrique.queiroz@email.com', '(31) 97345-6748', 'B-', 'Nenhuma'),
('Eliane Aparecida Moraes', '40.4578.29', '444.555.666-49', '1967-07-23', 'F', 'eliane.moraes@email.com', '(31) 97345-6749', 'A+', 'Mofo'),
('Caio César Domingues', '52.5689.30', '444.555.666-50', '2005-11-16', 'M', 'caio.domingues@email.com', '(31) 97345-6750', 'O+', 'Nenhuma');


INSERT INTO pacientes_planos (id_pacientes, id_planos_saude) VALUES
(1, 1), (2, 2), (3, 3), (4, 4), (5, 5), (6, 6), (7, 7), (8, 1), (9, 2), (10, 3),
(11, 4), (12, 5), (13, 6), (14, 7), (15, 1), (16, 2), (17, 3), (18, 4), (19, 5), (20, 6),
(21, 8), (22, 8), (23, 1), (24, 2), (25, 3), (26, 4), (27, 5), (28, 6), (29, 7), (30, 1),
(31, 8), (32, 2), (33, 3), (34, 4), (35, 5), (36, 6), (37, 7), (38, 1), (39, 2), (40, 3),
(41, 8), (42, 4), (43, 5), (44, 6), (45, 7), (46, 1), (47, 2), (48, 3), (49, 4), (50, 5);


INSERT INTO contatos_emergencia (id_pacientes, nome, cpf, data_nascimento, sexo, parentesco, telefone, email, observacoes) VALUES
(1, 'Roberto Silva Júnior', '555.666.777-01', '1985-06-15', 'M', 'Filho', '(11) 99988-7701', 'roberto.jr@email.com', 'Mora próximo ao hospital'),
(2, 'Cláudia Mendes', '555.666.777-02', '1978-03-10', 'F', 'Cônjuge', '(11) 99988-7702', 'claudia.mendes@email.com', NULL),
(3, 'Sérgio Oliveira', '555.666.777-03', '1965-11-20', 'M', 'Pai', '(11) 99988-7703', 'sergio.oliveira@email.com', NULL),
(4, 'Tereza Santos', '555.666.777-04', '1962-08-05', 'F', 'Mãe', '(11) 99988-7704', NULL, 'Ligar após as 18h no celular'),
(5, 'Matheus Souza', '555.666.777-05', '1993-02-14', 'M', 'Irmão', '(11) 99988-7705', 'matheus.souza@email.com', NULL),
(6, 'Luciana Rocha', '555.666.777-06', '1972-07-30', 'F', 'Cônjuge', '(11) 99988-7706', 'luciana.rocha@email.com', NULL),
(7, 'Paulo Pereira', '555.666.777-07', '1980-09-12', 'M', 'Cônjuge', '(11) 99988-7707', 'paulo.pereira@email.com', NULL),
(8, 'Marcos Ferreira', '555.666.777-08', '1974-04-18', 'M', 'Pai', '(11) 99988-7708', 'marcos.ferreira@email.com', NULL),
(9, 'Renato Alves', '555.666.777-09', '1988-12-01', 'M', 'Cônjuge', '(11) 99988-7709', 'renato.alves@email.com', NULL),
(10, 'Sandra Barbosa', '555.666.777-10', '1957-05-22', 'F', 'Mãe', '(11) 99988-7710', NULL, NULL),
(11, 'Fábio Ribeiro', '555.666.777-11', '1975-10-09', 'M', 'Cônjuge', '(11) 99988-7711', 'fabio.ribeiro@email.com', NULL),
(12, 'Elaine Dias', '555.666.777-12', '1987-01-27', 'F', 'Cônjuge', '(11) 99988-7712', 'elaine.dias@email.com', NULL),
(13, 'Cristina Monteiro', '555.666.777-13', '1971-06-03', 'F', 'Mãe', '(11) 99988-7713', 'cristina.monteiro@email.com', NULL),
(14, 'Silvia Castro', '555.666.777-14', '1975-08-19', 'F', 'Cônjuge', '(11) 99988-7714', 'silvia.castro@email.com', NULL),
(15, 'Pedro Pinto', '555.666.777-15', '1992-03-25', 'M', 'Irmão', '(11) 99988-7715', 'pedro.pinto@email.com', NULL),
(16, 'Carla Cunha', '555.666.777-16', '1986-11-11', 'F', 'Cônjuge', '(11) 99988-7716', 'carla.cunha@email.com', NULL),
(17, 'Márcia Cardoso', '555.666.777-17', '1977-04-07', 'F', 'Mãe', '(11) 99988-7717', 'marcia.cardoso@email.com', 'Responsável legal'),
(18, 'Daniela Freitas', '555.666.777-18', '1981-09-29', 'F', 'Cônjuge', '(11) 99988-7718', 'daniela.freitas@email.com', NULL),
(19, 'Jorge Lopes', '555.666.777-19', '1963-02-16', 'M', 'Pai', '(11) 99988-7719', NULL, NULL),
(20, 'Natália Nogueira', '555.666.777-20', '1989-07-04', 'F', 'Cônjuge', '(11) 99988-7720', 'natalia.nogueira@email.com', NULL),
(21, 'Leandro Baptista', '666.777.888-21', '1988-05-12', 'M', 'Filho', '(19) 98877-6621', 'leandro.baptista@email.com', NULL),
(22, 'Marta Vasconcelos', '666.777.888-22', '1958-12-30', 'F', 'Cônjuge', '(19) 98877-6622', NULL, 'Acompanhante principal'),
(23, 'Guilherme Farias', '666.777.888-23', '1987-08-21', 'M', 'Cônjuge', '(19) 98877-6623', 'guilherme.farias@email.com', NULL),
(24, 'Adriana Prado', '666.777.888-24', '1976-01-14', 'F', 'Cônjuge', '(19) 98877-6624', 'adriana.prado@email.com', NULL),
(25, 'Solange Duarte', '666.777.888-25', '1968-06-08', 'F', 'Mãe', '(19) 98877-6625', 'solange.duarte@email.com', NULL),
(26, 'Bianca Rezende', '666.777.888-26', '1984-10-17', 'F', 'Cônjuge', '(19) 98877-6626', 'bianca.rezende@email.com', NULL),
(27, 'Rogério Ramos', '666.777.888-27', '1983-03-02', 'M', 'Cônjuge', '(19) 98877-6627', 'rogerio.ramos@email.com', NULL),
(28, 'Simone Cavalcanti', '666.777.888-28', '1973-11-24', 'F', 'Cônjuge', '(19) 98877-6628', 'simone.cavalcanti@email.com', NULL),
(29, 'Artur Guedes', '666.777.888-29', '1991-04-19', 'M', 'Cônjuge', '(19) 98877-6629', 'artur.guedes@email.com', NULL),
(30, 'Célia Machado', '666.777.888-30', '1972-09-06', 'F', 'Mãe', '(19) 98877-6630', 'celia.machado@email.com', NULL),
(31, 'Flávia Andrade', '777.888.999-31', '1978-02-28', 'F', 'Filha', '(21) 97766-5531', 'flavia.andrade@email.com', 'Possui procuração médica'),
(32, 'Rosana Santana', '777.888.999-32', '1967-07-15', 'F', 'Cônjuge', '(21) 97766-5532', 'rosana.santana@email.com', NULL),
(33, 'Vitor Pacheco', '777.888.999-33', '1995-12-09', 'M', 'Irmão', '(21) 97766-5533', 'vitor.pacheco@email.com', NULL),
(34, 'Lúcia Borges', '777.888.999-34', '1979-05-01', 'F', 'Mãe', '(21) 97766-5534', 'lucia.borges@email.com', NULL),
(35, 'Otávio Tavares', '777.888.999-35', '1978-08-23', 'M', 'Cônjuge', '(21) 97766-5535', 'otavio.tavares@email.com', NULL),
(36, 'Débora Siqueira', '777.888.999-36', '1979-01-10', 'F', 'Cônjuge', '(21) 97766-5536', 'debora.siqueira@email.com', NULL),
(37, 'Cláudio Peixoto', '777.888.999-37', '1971-06-27', 'M', 'Pai', '(21) 97766-5537', 'claudio.peixoto@email.com', NULL),
(38, 'Raquel Torres', '777.888.999-38', '1993-11-04', 'F', 'Cônjuge', '(21) 97766-5538', 'raquel.torres@email.com', NULL),
(39, 'Eduardo Braga', '777.888.999-39', '1986-04-12', 'M', 'Cônjuge', '(21) 97766-5539', 'eduardo.braga@email.com', NULL),
(40, 'Denise Pinheiro', '777.888.999-40', '1970-09-18', 'F', 'Cônjuge', '(21) 97766-5540', 'denise.pinheiro@email.com', NULL),
(41, 'Gustavo Miranda', '888.999.000-41', '1984-03-07', 'M', 'Filho', '(31) 96655-4441', 'gustavo.miranda@email.com', NULL),
(42, 'Patrícia Leal', '888.999.000-42', '1976-08-25', 'F', 'Cônjuge', '(31) 96655-4442', 'patricia.leal@email.com', NULL),
(43, 'Renan Amaral', '888.999.000-43', '1994-01-19', 'M', 'Cônjuge', '(31) 96655-4443', 'renan.amaral@email.com', NULL),
(44, 'Valéria Fonseca', '888.999.000-44', '1975-06-11', 'F', 'Mãe', '(31) 96655-4444', 'valeria.fonseca@email.com', NULL),
(45, 'Igor Barreto', '888.999.000-45', '1988-10-03', 'M', 'Cônjuge', '(31) 96655-4445', 'igor.barreto@email.com', NULL),
(46, 'Regina Campos', '888.999.000-46', '1966-02-22', 'F', 'Cônjuge', '(31) 96655-4446', 'regina.campos@email.com', NULL),
(47, 'Nelson Figueiredo', '888.999.000-47', '1975-07-14', 'M', 'Cônjuge', '(31) 96655-4447', 'nelson.figueiredo@email.com', NULL),
(48, 'Amanda Queiroz', '888.999.000-48', '1995-12-28', 'F', 'Irmã', '(31) 96655-4448', 'amanda.queiroz@email.com', NULL),
(49, 'César Moraes', '888.999.000-49', '1965-05-09', 'M', 'Cônjuge', '(31) 96655-4449', 'cesar.moraes@email.com', NULL),
(50, 'Luciano Domingues', '888.999.000-50', '1977-09-30', 'M', 'Pai', '(31) 96655-4450', 'luciano.domingues@email.com', 'Responsável por menor de idade');

