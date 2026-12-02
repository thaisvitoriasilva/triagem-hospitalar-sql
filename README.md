# Projeto Triagem - BD 

O seguinte projeto tem como objetivo esquematizar um banco de dados para um sistema de triagem hospitalar. Tendo como publico alvo funcionários da enfermaria e recepcionistas.

[Abrir Protótipo no Figma](https://www.figma.com/site/6K4MGdQre6JLNM1Iv6bpxU/Sem-t%C3%ADtulo?node-id=0-1&t=mLk1EXo8hHlQyytQ-1)

## Ordem de execução

Cada arquivo depende das tabelas criadas pelos anteriores. Execute nesta ordem:

| # | Arquivo | Conteúdo | Telas |
|---|---|---|---|
| 1 | `cadastro_dos_pacientes.sql` | Pacientes, contatos de emergência e planos de saúde | Cadastro e atualização de paciente |
| 2 | `funcionarios_e_alas.sql` | Funcionários (login), alas e divisão de trabalho | Login |
| 3 | `triagem_atendimento.sql` | Atendimentos, triagens, sintomas, comorbidades, medicamentos e sinais vitais | Novo atendimento, triagem |
| 4 | `encaminhamento_auditoria_lgpd.sql` | Níveis de risco, setores, classificação, encaminhamento e logs de auditoria | Encaminhamento, painel de auditoria |
| 5 | `dashboard.sql` | Salas de triagem, turnos dos funcionários e consultas do dashboard | Classificação de pacientes (dashboard) |
| 6 | `fila_atendimento.sql` | Alas de destino, situação dos atendimentos e consultas da fila | Fila de atendimento |

Consultas de exemplo, para executar depois dos seis arquivos acima:

- `SelectcomJoin.sql`
- `exemplo_select.sql`
- `att_cadastro.sql`

O arquivo `cadastro_dos_pacientes.sql` cria o banco `triagem_hospital`. Em servidores sem permissão para criar bancos (como o MySQL da faculdade), comente as linhas `CREATE DATABASE` e `USE` e selecione o banco disponível antes de executar.

## Auditoria e LGPD

O sistema trata dados pessoais e dados de saúde de pacientes, que a LGPD classifica como dados sensíveis.

**Base legal.** O tratamento de dados de saúde para atendimento é feito com base na tutela da saúde, em procedimento realizado por profissionais e serviços de saúde (LGPD, art. 11, II, "f"). Por isso o sistema não pede consentimento ao paciente para registrar a triagem. Como o paciente não usa o sistema, não há tela de termo de consentimento: quem opera o sistema são os funcionários.

**Medidas no banco de dados:**

| Medida | Onde |
|---|---|
| Acesso por funcionário identificado, com cargo e situação (ativo ou inativo) | `funcionarios` |
| Senhas armazenadas como hash, nunca em texto puro (simulado nos dados de exemplo) | `funcionarios.senha` |
| Registro de quem consultou o prontuário de cada paciente, quando, por qual tela e com qual motivo | `log_consulta_prontuario` |
| Registro de exportações de dados de pacientes (documento, formato e motivo) | `log_exportacao_dados` |
| Registro de inclusões e alterações, com os dados anteriores e os novos | `log_auditoria` |
| Alertas para comportamentos de risco, como acesso em massa a prontuários | `alertas_auditoria` |
| Datas de registro automáticas (`DEFAULT CURRENT_TIMESTAMP`) | atendimentos, triagens, logs |

**Medidas nas telas:** o CPF aparece mascarado (`***.456.789-**`) e o painel de auditoria permite consultar e exportar os registros de acesso.

**Guarda dos dados.** Os registros de atendimento fazem parte do prontuário, que deve ser guardado por no mínimo 20 anos (Lei 13.787/2018). Por isso o sistema não prevê a exclusão desses registros.
