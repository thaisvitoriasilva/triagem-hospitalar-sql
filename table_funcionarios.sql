#pessoal falta essa tela no figma :( estou na duvida se precisa mesmo

CREATE TABLE setores (
    id_setores INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(50) NOT NULL UNIQUE,
    capacidade INT
);

CREATE TABLE funcionarios (
    id_funcionarios INT PRIMARY KEY AUTO_INCREMENT,
    id_setores INT NOT NULL,
    nome VARCHAR(100) NOT NULL,
    cpf VARCHAR(14) NOT NULL UNIQUE,
    email VARCHAR(100) NOT NULL UNIQUE,
    telefone VARCHAR(20),
    funcao VARCHAR(50) NOT NULL,
    registro_conselho VARCHAR(20),
    data_admissao DATE NOT NULL,
    senha_hash VARCHAR(255) NOT NULL,
    ativo BOOLEAN DEFAULT TRUE,
    criado_em TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (id_setores) REFERENCES setores(id_setores)
);

