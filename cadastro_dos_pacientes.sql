-- As seguintes tabelas organizam os dados de cadastro dos pacientes na recepção, os planos de saúde e relacionar ambos. O DATABASE utilizado é ficticio. 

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
