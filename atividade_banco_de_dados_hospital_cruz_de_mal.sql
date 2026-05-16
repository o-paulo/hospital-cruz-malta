CREATE DATABASE hospital_cruz_de_malta;

USE hospital_cruz_de_malta;

CREATE TABLE pacientes (
    id_paciente INT PRIMARY KEY,
    nome_completo VARCHAR(100),
    idade TINYINT(3),
    sexo CHAR(1),
    data_cadastro DATE,
    data_nascimento DATE,
    etnia VARCHAR(20),
    cpf CHAR(11) UNIQUE,
    rg CHAR(9) UNIQUE,
    nome_pai CHAR(100),
    nome_mae CHAR(100),
    telefone VARCHAR(20),
    profissao CHAR(50),
    escolaridade CHAR(40),
    segundo_telefone TINYINT,
    nacionalidade CHAR(30),
    naturalidade CHAR(30),
    nome_responsavel CHAR(100),
    id_medico INT REFERENCES medicos(id_medico),
    id_historico INT REFERENCES historico_medico(id_historico)
);

CREATE TABLE medicos (
    id_medico INT PRIMARY KEY,
    nome CHAR(100) NOT NULL,
    crm CHAR(6) NOT NULL,
    uf_crm CHAR(5) NOT NULL,
    especialidade CHAR(100) NOT NULL,
    status CHAR(10),
    email CHAR(50),
    telefone VARCHAR(20)
);

CREATE TABLE historico_medico (
    id_historico INT PRIMARY KEY,
    doencas_pre_existentes VARCHAR(1000),
    alergias VARCHAR(500),
    medicacao_atual CHAR(255),
    id_paciente INT REFERENCES pacientes(id_paciente)
);

INSERT INTO medicos (id_medico, nome, crm, uf_crm, especialidade, status, email, telefone) VALUES
(1, 'Dr. Arnaldo Silva', '123456', 'SP', 'Cardiologia', 'Ativo', 'arnaldo@clinica.com', 11),
(2, 'Ana Paula Silva', '111111', 'SP', 'Cardiologia', 'Ativo', 'ana.paula@email.com', 11),
(3, 'Bruno Gomes', '222222', 'RJ', 'Pediatria', 'Ativo', 'bruno.g@email.com', 21),
(4, 'Carla Souza', '333333', 'MG', 'Dermatologia', 'Ativo', 'carla.s@email.com', 31),
(5, 'Diego Lima', '444444', 'RS', 'Ortopedia', 'Inativo', 'diego.l@email.com', 51),
(6, 'Elena Meireles', '555555', 'PR', 'Ginecologia', 'Ativo', 'elena.m@email.com', 41),
(7, 'Fabio Junior', '666666', 'SC', 'Neurologia', 'Ativo', 'fabio.j@email.com', 48),
(8, 'Gisele Bünd', '777777', 'BA', 'Psiquiatria', 'Ativo', 'gisele.b@email.com', 71),
(9, 'Helio Santos', '888888', 'PE', 'Urologia', 'Ativo', 'helio.s@email.com', 81),
(10, 'Iara Costa', '999999', 'GO', 'Endocrinologia', 'Ativo', 'iara.c@email.com', 62),
(11, 'Jorge Amado', '101010', 'DF', 'Clínico Geral', 'Ativo', 'jorge.a@email.com', 61);

INSERT INTO historico_medico (id_historico, doencas_pre_existentes, alergias, medicacao_atual, id_paciente) VALUES
(101, 'Hipertensão', 'Penicilina', 'Enalapril 20mg', NULL),
(100, 'Nenhuma', 'Poeira', 'Nenhum', NULL), (102, 'Diabetes', 'Nenhuma', 'Metformina', NULL),
(103, 'Asma', 'Aspirina', 'Bombinha', NULL), (104, 'Hipertensão', 'Nenhuma', 'Losartana', NULL),
(105, 'Nenhuma', 'Frutos do mar', 'Nenhum', NULL), (106, 'Rinite', 'Gato', 'Anti-histamínico', NULL),
(107, 'Anemia', 'Nenhuma', 'Sulfato Ferroso', NULL), (108, 'Gastrite', 'Lactose', 'Omeprazol', NULL),
(109, 'Nenhuma', 'Nenhuma', 'Nenhum', NULL), (110, 'Hipotireoidismo', 'Iodo', 'Levotiroxina', NULL),
(111, 'Colesterol Alto', 'Nenhuma', 'Sinvastatina', NULL), (112, 'Nenhuma', 'Dipirona', 'Nenhum', NULL),
(113, 'Ansiedade', 'Nenhuma', 'Sertralina', NULL), (114, 'Nenhuma', 'Nenhuma', 'Nenhum', NULL),
(115, 'Enxaqueca', 'Nenhuma', 'Sumatriptana', NULL), (116, 'Artrite', 'Nenhuma', 'Metotrexato', NULL),
(117, 'Nenhuma', 'Látex', 'Nenhum', NULL), (118, 'Diabetes Tipo 1', 'Nenhuma', 'Insulina', NULL),
(119, 'Refluxo', 'Nenhuma', 'Pantoprazol', NULL), (120, 'Nenhuma', 'Nenhuma', 'Nenhum', NULL);

INSERT INTO pacientes (id_paciente, nome_completo, idade, sexo, data_cadastro, data_nascimento, cpf, rg, id_medico, id_historico) VALUES
(1, 'Jose Silva', 30, 'M', '2023-01-10', '1993-05-15', '11111111111', '111111111', 1, 101),
(2, 'Maria Oliveira', 25, 'F', '2023-01-12', '1998-08-20', '22222222222', '222222222', 2, 102),
(3, 'Pedro Santos', 40, 'M', '2023-01-15', '1983-02-10', '33333333333', '333333333', 3, 103),
(4, 'Lucas Souza', 12, 'M', '2023-02-01', '2011-11-30', '44444444444', '444444444', 2, 104),
(5, 'Ana Costa', 55, 'F', '2023-02-05', '1968-04-12', '55555555555', '555555555', 5, 105),
(6, 'Marcos Lima', 62, 'M', '2023-02-10', '1961-07-22', '66666666666', '666666666', 1, 106),
(7, 'Julia Ferreira', 19, 'F', '2023-03-01', '2004-12-05', '77777777777', '777777777', 7, 107),
(8, 'Roberto Carlos', 75, 'M', '2023-03-15', '1948-10-10', '88888888888', '888888888', 8, 108),
(9, 'Fernanda Montenegro', 80, 'F', '2023-03-20', '1943-09-15', '99999999999', '999999999', 10, 109),
(10, 'Paulo Coelho', 48, 'M', '2023-04-01', '1975-01-01', '10101010101', '101010101', 9, 110),
(11, 'Tais Araujo', 35, 'F', '2023-04-10', '1988-06-18', '11211211211', '112112112', 3, 111),
(12, 'Lázaro Ramos', 38, 'M', '2023-04-12', '1985-03-25', '12312312312', '123123123', 6, 112),
(13, 'Ivete Sangalo', 50, 'F', '2023-05-01', '1973-05-27', '13131313131', '131313131', 7, 113),
(14, 'Caetano Veloso', 79, 'M', '2023-05-15', '1944-08-07', '14141414141', '141414141', 10, 114),
(15, 'Anitta Machado', 28, 'F', '2023-06-01', '1995-03-30', '15151515151', '151515151', 3, 115),
(16, 'Neymar Junior', 31, 'M', '2023-06-10', '1992-02-05', '16161616161', '161616161', 4, 116),
(17, 'Gisele Oliveira', 42, 'F', '2023-07-01', '1981-07-20', '17171717171', '171717171', 5, 117),
(18, 'Thiago Lacerda', 45, 'M', '2023-07-15', '1978-01-19', '18181818181', '181818181', 4, 118),
(19, 'Camila Queiroz', 29, 'F', '2023-08-01', '1994-06-27', '19191919191', '191919191', 3, 119),
(20, 'Fábio Assunção', 51, 'M', '2023-08-10', '1972-08-10', '20202020202', '202020202', 8, 120),
(500, 'João da Silva Sauro', 45, 'M', '2023-10-27', '1978-05-15', 'Parda', '12345678901', '123456789', 101);



SELECT * FROM medicos; # Selecionando todos os medicos
SELECT * FROM pacientes; # Selecionando todos os pacientes
SELECT * FROM pacientes WHERE sexo = 'F'; # Consultando apenas pacientes do sexo feminino
SELECT * FROM pacientes WHERE sexo = 'M'; # Consultando apenas pacientes do sexo feminino
SELECT * FROM pacientes WHERE idade <= 18; # Consultando pacientes com idade inferior ou igual a 18
SELECT * FROM medicos WHERE nome = 'Iara Costa'; # Consultando a medica pelo nome 'Iara Costa'
SELECT * FROM medicos WHERE nome = 'Fabio Assunção'; # Consultando a medica pelo nome 'Iara Costa'
SELECT * FROM medicos WHERE status = 'Ativo'; # Consultando medicos que estao com o CRM ativo
SELECT * FROM medicos WHERE especialidade = 'Cardiologia'; # Consultamos medicos com especialidade igual a 'Cardiologia'
SELECT * FROM medicos WHERE especialidade = 'Clínico Geral'; # Consultamos medicos com especialidade igual a 'Clínico Geral'
SELECT * FROM medicos WHERE uf_crm = 'SP' ORDER BY nome; # Consultando todos os medicos que o CRM é do estado de SP e ordenado de forma crescente pela coluna nome
SELECT uf_crm, COUNT(uf_crm) AS contagem_uf FROM medicos GROUP BY uf_crm; # Consultando a quantidade de medicos por estado atraves da coluna uf_crm
SELECT * FROM pacientes ORDER BY nome_completo DESC; # Consultando todos os pacientes ordenando em ordem descrescente
SELECT * FROM pacientes WHERE nome_completo LIKE 'M%'; # Consultando paciente que o nome_completo comeca com a letra M
SELECT AVG(idade) FROM pacientes; # Consultando a media de idade dos pacientes
SELECT COUNT(sexo) FROM pacientes WHERE sexo = 'M'; # Consultando quantos pacientes do sexo masculino existem cadastrados
SELECT sexo, COUNT(*) AS total FROM pacientes GROUP BY sexo; # Calculando quantos pacientes homens e mulheres existem na base
SELECT COUNT(nome) AS total_medicos, especialidade FROM medicos GROUP BY especialidade ORDER BY total_medicos DESC; # Consultando o total de medicos por especialidade e ordenando do maior para o menor
SELECT nome, email FROM medicos WHERE email LIKE 'a%'; # Consultando email de medicos que comecem com a letra A
SELECT data_nascimento FROM pacientes WHERE data_nascimento > '1980-01-01'; # Consultando pacientes com a data de nascimento maior que 1980-01-01