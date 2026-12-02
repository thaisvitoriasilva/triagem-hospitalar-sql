-- Nesse arquivo estão concentradas as informações dos funcionários, alas hospitalares
-- e quem está responsável por cada uma delas. No Figma, apenas o enfermeiro atribui
-- funcionários à ala. As alas já são inerentes ao sistema.

CREATE TABLE funcionarios (
    id_funcionario INT PRIMARY KEY AUTO_INCREMENT,
    nome_funcionario VARCHAR(100) NOT NULL,
    num_registro INT NOT NULL UNIQUE,
    cargo VARCHAR(15) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    senha VARCHAR(255) NOT NULL,
    ativo BOOLEAN DEFAULT TRUE,
    token_recuperacao VARCHAR(255),
    expiracao_token DATETIME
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

-- aqui as senhas estariam criptografadas

INSERT INTO funcionarios (nome_funcionario, num_registro, cargo, email, senha) VALUES
('Ana Beatriz Silva', 1001, 'Enfermeira', 'ana.silva@santatereza.com.br', '$2b$10$K9x!mP2#qL8@vR4*zW1$eN7&yT5%uI3^oA6(sD9)fG0+hJ'),
('Carlos Eduardo Mendes', 1002, 'Doutor', 'carlos.mendes@santatereza.com.br', '$2b$10$M4n@bV7*cX2!zL9#kJ5$hG8&fD3%sA1^qW6(eR4)tY0+uI'),
('Mariana Costa Oliveira', 1003, 'Enfermeira', 'mariana.oliveira@santatereza.com.br', '$2b$10$P8o#iU3&yT6%rE9$wQ2!aS5*dF8@gH1^jK4(lZ7)xC0+vB'),
('João Pedro Santos', 1004, 'Doutor', 'joao.santos@santatereza.com.br', '$2b$10$L2k$jH7^gF4%dS9&aP3*oI6!uY1#tR8@eW5(qM0)nB2+vC'),
('Fernanda Lima Souza', 1005, 'Enfermeira', 'fernanda.souza@santatereza.com.br', '$2b$10$Q5w!eR8@tY3#uI6$oP9%aS2^dF7&gH4*jK1(lZ0)xC5+vB'),
('Ricardo Almeida Rocha', 1006, 'Doutor', 'ricardo.rocha@santatereza.com.br', '$2b$10$Z9x*cV4&bN7%mL2$kJ5#hG8@fD1!sA6^qW3(eR0)tY9+uI'),
('Juliana Martins Pereira', 1007, 'Enfermeira', 'juliana.pereira@santatereza.com.br', '$2b$10$T6y^uI1&oP4*aS7!dF2@gH5#jK8$lZ3%xC9(vB0)nM6+qW'),
('Lucas Gabriel Ferreira', 1008, 'Doutor', 'lucas.ferreira@santatereza.com.br', '$2b$10$R3e%wQ8$aS1#dF4@gH7!jK2*lZ5&xC9^vB6(nM0)pO3+iU'),
('Camila Rodrigues Alves', 1009, 'Enfermeira', 'camila.alves@santatereza.com.br', '$2b$10$G7h@jK2!lZ5#xC8$vB1%nM4^qW9&eR6*tY3(uI0)oP7+aS'),
('Rafael Gomes Barbosa', 1010, 'Doutor', 'rafael.barbosa@santatereza.com.br', '$2b$10$D4f&gH9*jK2!lZ7@xC4#vB1$nM8%qW5^eR2(tY0)uI4+oP'),
('Patrícia Nunes Ribeiro', 1011, 'Enfermeira', 'patricia.ribeiro@santatereza.com.br', '$2b$10$S1a#dF6$gH9%jK2^lZ5&xC8*vB3!nM7@qW4(eR0)tY1+uI'),
('Bruno Carvalho Dias', 1012, 'Doutor', 'bruno.dias@santatereza.com.br', '$2b$10$W8q!eR3@tY6#uI9$oP2%aS5^dF8&gH1*jK4(lZ0)xC8+vB'),
('Letícia Araújo Monteiro', 1013, 'Enfermeira', 'leticia.monteiro@santatereza.com.br', '$2b$10$N5m*bV2&cX7%zL4$kJ9#hG6@fD3!sA8^qW1(eR0)tY5+uI'),
('Gustavo Henrique Castro', 1014, 'Doutor', 'gustavo.castro@santatereza.com.br', '$2b$10$Y2t^uI7&oP4*aS9!dF6@gH3#jK8$lZ1%xC5(vB0)nM2+qW'),
('Amanda Correia Pinto', 1015, 'Enfermeira', 'amanda.pinto@santatereza.com.br', '$2b$10$C9v%bN4$mL7#kJ2@hG5!fD8*sA3&qW6^eR1(tY0)uI9+oP'),
('Rodrigo Teixeira Cunha', 1016, 'Doutor', 'rodrigo.cunha@santatereza.com.br', '$2b$10$H6j@kL1!zX4#cV7$bN2%mQ5^wE8&rT3*yU9(iO0)pA6+sD'),
('Beatriz Moura Cardoso', 1017, 'Enfermeira', 'beatriz.cardoso@santatereza.com.br', '$2b$10$F3g&hJ8*kL5!zX2@cV9#bN6$mQ1%wE4^rT7(yU0)iO3+pA'),
('Tiago Moreira Freitas', 1018, 'Doutor', 'tiago.freitas@santatereza.com.br', '$2b$10$V7b#nM2$qW5%eR8^tY1&uI4*oP9!aS6@dF3(gH0)jK7+lZ'),
('Larissa Vieira Lopes', 1019, 'Enfermeira', 'larissa.lopes@santatereza.com.br', '$2b$10$E4r!tY9@uI2#oP5$aS8%dF1^gH6&jK3*lZ7(xC0)vB4+nM'),
('Felipe Azevedo Nogueira', 1020, 'Doutor', 'felipe.nogueira@santatereza.com.br', '$2b$10$X1z*cV6&bN9%mL4$kJ7#hG2@fD5!sA8^qW3(eR0)tY1+uI');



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
