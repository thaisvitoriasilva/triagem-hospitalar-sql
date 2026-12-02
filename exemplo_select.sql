-- consulta da paciente 'Dalva'

SELECT id_pacientes, numero_carteirinha, nome
FROM pacientes
WHERE numero_carteirinha LIKE '%234521%'
   OR nome LIKE '%Dalva%'
ORDER BY nome;
