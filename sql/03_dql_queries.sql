-- 1. Pessoas nascidas a partir do ano 2000 ordenadas por data de nascimento
SELECT 
    id_pessoa,
    nome,
    cpf,
    data_nascimento,
    telefone
FROM pessoa
WHERE data_nascimento >= '2000-01-01'
ORDER BY data_nascimento;

-- 2. Pacientes com tipagem sanguínea O+ ou A-
SELECT 
    id_paciente,
    num_cartao_sus,
    tipo_sanguineo
FROM paciente
WHERE tipo_sanguineo IN ('O+', 'A-')
ORDER BY id_paciente;

-- 3. Médicos das especialidades de Cardiologia ou Traumatologia
SELECT 
    id_medico,
    crm,
    especialidade
FROM medico
WHERE especialidade IN ('Cardiologia', 'Traumatologia')
ORDER BY crm;

-- 4. Unidades hospitalares localizadas no bairro Belo Horizonte
SELECT 
    id_departamento,
    sigla,
    nome_departamento,
    localizacao
FROM departamento
WHERE localizacao LIKE '%Belo Horizonte%'
ORDER BY nome_departamento;

-- 5. Leitos disponíveis ('LIVRE') para novas internações
SELECT 
    id_leito,
    codigo,
    ala,
    status,
    id_departamento
FROM leito
WHERE status = 'LIVRE'
ORDER BY codigo;

-- 6. Internações atualmente em andamento (sem data de alta registrada)
SELECT 
    id_paciente,
    id_leito,
    data_entrada,
    observacao
FROM internacao
WHERE data_alta IS NULL
ORDER BY data_entrada;

-- 7. Consultas médicas com status agendado
SELECT 
    id_consulta,
    data_hora,
    motivo,
    status,
    id_paciente,
    id_medico
FROM consulta
WHERE status = 'AGENDADA'
ORDER BY data_hora;

-- 8. Exames solicitados que ainda aguardam emissão de laudo
SELECT 
    id_exame,
    tipo_exame,
    data_solicitacao,
    id_paciente
FROM exame
WHERE laudo_resultado IS NULL
ORDER BY data_solicitacao;

-- 9. Histórico de prontuários clínicos ordenados do mais recente ao mais antigo
SELECT 
    id_prontuario,
    data_atendimento,
    diagnostico_cid,
    observacoes,
    id_paciente,
    id_medico
FROM prontuario
ORDER BY data_atendimento DESC;

-- 10. Medicamentos com estoque acima de 300 unidades
SELECT 
    id_medicamento,
    nome_generico,
    dosagem,
    quantidade_estoque
FROM medicamento
WHERE quantidade_estoque > 300
ORDER BY quantidade_estoque DESC;