DROP TABLE IF EXISTS TRABALHA_EM;
DROP TABLE IF EXISTS DEPENDENTE;
DROP TABLE IF EXISTS PROJETO;
DROP TABLE IF EXISTS LOCALIZACOES_DEP;
DROP TABLE IF EXISTS FUNCIONARIO;
DROP TABLE IF EXISTS DEPARTAMENTO;
CREATE TABLE DEPARTAMENTO(
  Dnumero INT PRIMARY KEY,
  Dnome VARCHAR(50),
  Cpf_gerente CHAR(11),
  Data_inicio_gerente DATE
);


CREATE TABLE FUNCIONARIO(
  Cpf CHAR(11) PRIMARY KEY,
  Nome VARCHAR(100),
  Datanasc DATE,
  Endereco VARCHAR(200),
  Sexo CHAR(1),
  Salario DECIMAL(10,2),
  Cpf_supervisor CHAR(11),
  Dnumero INT,
  FOREIGN KEY(Dnumero) REFERENCES DEPARTAMENTO(Dnumero)
);


CREATE TABLE LOCALIZACOES_DEP (
  Dnumero INT,
  Dlocal VARCHAR(100),
  FOREIGN KEY (Dnumero) REFERENCES DEPARTAMENTO(Dnumero)
);
CREATE TABLE PROJETO(
  Projnumero INT PRIMARY KEY,
  Projnome VARCHAR(100),
  Projlocal VARCHAR(100),
  Dnumero INT,
  FOREIGN KEY (Dnumero) REFERENCES DEPARTAMENTO(Dnumero)
);
CREATE TABLE TRABALHA_EM(
  Fcpf CHAR (11),
  Projnumero INT,
  Horas DECIMAL(5,2),
  FOREIGN KEY (Fcpf) REFERENCES FUNCIONARIO(Cpf),
  FOREIGN KEY (Projnumero) REFERENCES PROJETO (Projnumero)
);
CREATE TABLE DEPENDENTE (
  Fcpf CHAR(11),
  Nome_dependente VARCHAR(100),
  Sexo CHAR(1),
  Datanasc DATE,
  Parentesco VARCHAR(50),
  FOREIGN KEY (Fcpf) REFERENCES FUNCIONARIO(Cpf)
);
INSERT INTO DEPARTAMENTO VALUES
(1, 'Pesquisa', '11111111111', '2020-01-01'),
(5, 'Administração', '22222222222', '2019-09-19'),
(10, 'Operações', '33333333333', '2021-02-21');
INSERT INTO FUNCIONARIO VALUES
('11111111111', 'Marcos Viana', '1980-04-18', 'Rua Azul, Coxim-MS', 'M', 15500, NULL, 1),
('22222222222', 'Flávia Ferreira', '1977-11-03', 'Rua Diamante, Campo Grande-MS', 'F', 16200, NULL, 5),
('33333333333', 'Ricardo de Castro', '1985-06-27', 'Rua Primavera, Rio Verde-MS', 'M', 17100, NULL, 10),
('44444444444', 'Maria Julia Silva', '1999-05-10', 'Rua Amarela, Coxim-MS', 'F', 7500, NULL, 1),
('55555555555', 'Carlinda Almeida Mendonça', '1997-10-02', 'Rua Branca, Coxim-MS', 'F', 9500, NULL, 1),
('66666666666', 'Juliano Florencio', '1992-02-12', 'Rua Verde, Coxim-MS', 'M', 5200, NULL, 5),
('77777777777', 'Lucas Pereira', '1988-08-08', 'Rua Marrom, Campo Grande-MS', 'M', 11500, NULL, 10);
INSERT INTO LOCALIZACOES_DEP VALUES
(1, 'Coxim'),
(5, 'Campo Grande'),
(10, 'Rio Verde');
INSERT INTO PROJETO VALUES
(1, 'Alpha', 'Coxim', 1),
(2, 'Beta', 'Campo Grande', 5),
(3, 'Gamma', 'Rio Verde', 10),
(7, 'ProjetoX', 'Coxim', 1);
INSERT INTO TRABALHA_EM VALUES
('44444444444', 1, 20),
('55555555555', 2, 15),
('77777777777', 3, 30);
INSERT INTO DEPENDENTE VALUES
('44444444444', 'Carlos da Silva', 'M', '2010-05-01', 'Filho');
SELECT Datanasc, Endereco
From FUNCIONARIO
WHERE Nome='Maria Julia Silva';
SELECT F.nome, F.Endereco
FROM FUNCIONARIO F
JOIN DEPARTAMENTO D ON F.Dnumero=D.Dnumero
WHERE D.DNOME='Pesquisa';
SELECT P.Projnumero,
       P.Dnumero,
       F.Nome AS Sobrenome_Gerente,
       F.Endereco,
       F.Datanasc
FROM PROJETO P
JOIN DEPARTAMENTO D ON P.Dnumero = D.Dnumero
JOIN FUNCIONARIO F ON D.Cpf_gerente = F.Cpf
WHERE P.Projlocal = 'Coxim';
SELECT Cpf FROM FUNCIONARIO;
SELECT F.Cpf, D.Dnome
FROM FUNCIONARIO F
CROSS JOIN DEPARTAMENTO D;
SELECT Nome,Salario FROM FUNCIONARIO;
SELECT DISTINCT Salario
FROM FUNCIONARIO;
SELECT Nome,Endereco
FROM FUNCIONARIO
WHERE Endereco LIKE '%Coxim%';
SELECT Nome, Salario
FROM FUNCIONARIO
WHERE Dnumero=5 and Salario BETWEEN 5000 AND 10000;
UPDATE PROJETO
SET Projlocal = 'Rio Verde',
    Dnumero = 10
WHERE Projnumero = 7;
SELECT *
FROM PROJETO
WHERE Projnumero = 7;
SELECT *
FROM FUNCIONARIO;
SELECT name FROM sqlite_master WHERE type='table';