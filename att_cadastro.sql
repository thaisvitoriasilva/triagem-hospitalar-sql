-- a página do figma que atualiza dados 

-- primeiro a busca:
SELECT * FROM pacientes WHERE numero_carteirinha LIKE '%23.4521.45%';

-- depois a alteração de dados 
UPDATE pacientes
SET email_paciente = 'dalvanovo@gmail.com',
    telefone = '(11) 19994400746'
WHERE numero_carteirinha = '23.4521.45';
