-consulta da paciente 'Dalva'

SELECT id_paciente, codigo, nome
FROM pacientes
WHERE codigo LIKE '%23.4521%'
   OR nome LIKE '%Dálva%'
ORDER BY nome;
