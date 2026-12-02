
-- aqui sao os funcionarios e quantas triagens realizaram
  
SELECT f.nome_funcionario, COUNT(t.id_triagem) AS total
FROM funcionarios f
INNER JOIN triagens t
ON f.id_funcionario = t.id_funcionario
GROUP BY f.nome_funcionario;


-- aqui quantidade de funcionários por ala
-- -----------------------------------------------------
SELECT a.divisao AS ala, COUNT(d.funcionario_resp) AS total_funcionarios
FROM alas_hospital a
LEFT JOIN divisao_trabalho d
ON a.divisao = d.divisao
GROUP BY a.divisao;

-- quem trabalha em cada ala

SELECT a.divisao AS ala, f.nome_funcionario, f.cargo
FROM alas_hospital a
INNER JOIN divisao_trabalho d
ON a.divisao = d.divisao
INNER JOIN funcionarios f
ON d.funcionario_resp = f.id_funcionario
WHERE f.cargo = 'Enfermeira'
ORDER BY a.divisao, f.nome_funcionario;
