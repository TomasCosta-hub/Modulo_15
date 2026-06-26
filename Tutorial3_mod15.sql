create database Bibliotecadb;

create table funcionarios (
	id_funcionario int primary key,
    nome VARCHAR (100),
    departamento varchar(50),
    salario decimal(8,2)
);

CREATE TABLE Professores (
id_professor INT PRIMARY KEY,
nome VARCHAR(50),
especialidade VARCHAR(50)
);

CREATE TABLE Salas (
id_sala INT PRIMARY KEY,
capacidade INT
);


create table Livros(
	id_livro int primary key,
    titulo varchar(100),
    autor varchar(100),
    ano int
);

create table clientes(
	id_cliente int primary key,
    nome varchar(100),
    morada varchar(150),
    telefone varchar(15),
    email float
);

create table encomendas(
	id_encomenda int primary key,
    data_encomenda Date,
    valor decimal(8,2),
    id_cliente int,
    foreign key (id_cliente)
    references clientes(id_cliente)
);

ALTER TABLE Alunos ADD email VARCHAR(100);

ALTER TABLE Alunos ADD telefone VARCHAR(20);

ALTER TABLE Alunos ADD morada VARCHAR(100);

alter table clientes add data_nascimento DATE;

alter table clientes add genero varchar(10);

alter table clientes add codigo_postal Varchar(10);

alter table clientes drop column morada;

alter table clientes drop column telefone;

create index idx_email on clientes(email);

create index idx_disciplina on disciplinas(disciplina);

create index idx_especialidade on funcionarios(especialidade);

CREATE INDEX idx_capacidade ON Salas(capacidade);

CREATE INDEX idx_nome ON Alunos(nome);

CREATE INDEX idx_curso ON Alunos(curso);

CREATE INDEX idx_idade ON Alunos(idade);

DROP TABLE Salas;

DROP INDEX idx_nome;

DROP TABLE Professores;

DROP TABLE Livros;

DROP TABLE Produtos;

DROP INDEX idx_curso ON Cursos;

DROP INDEX idx_idade ON Clientes;

INSERT INTO Alunos VALUES (4,'Daniel','GPSI',17);

INSERT INTO Alunos VALUES (4,'Daniel','GPSI',17);

INSERT INTO Disciplinas VALUES (3,'Redes',120);

INSERT INTO Alunos VALUES
(6, 'Filipe', 'PSI', 17),
(7, 'Gabriela', 'GPSI', 18),
(8, 'Hugo', 'PSI', 16);

INSERT INTO Disciplinas VALUES
(4, 'Sistemas Operativos', 100),
(5, 'Matemática', 90);

UPDATE Alunos SET idade = 18 WHERE id_aluno = 1;

UPDATE Alunos SET curso = 'Informática' WHERE id_aluno = 2;

UPDATE Disciplinas SET horas = 120 WHERE id_disc = 2;

UPDATE Alunos SET idade = 17 WHERE nome = 'Carla';

UPDATE Alunos SET curso = 'GPSI' WHERE nome = 'Ana';

UPDATE Disciplinas SET horas = 180 WHERE nome_disciplina = 'Programação';

UPDATE Disciplinas SET horas = 90;

UPDATE Disciplinas SET horas = horas + 10;

DELETE FROM Alunos WHERE id_aluno = 3;

DELETE FROM Disciplinas WHERE id_disc = 2;

DELETE FROM Alunos WHERE idade < 17;

DELETE FROM Alunos WHERE nome = 'Bruno';

DELETE FROM Alunos WHERE curso = 'PSI';

DELETE FROM Disciplinas WHERE horas < 100;

DELETE FROM Salas;

start TRANSACTION;
UPDATE Alunos
SET idade = 20
WHERE id_aluno = 1;
COMMIT;

start TRANSACTION;
DELETE FROM Alunos
WHERE id_aluno = 2;
ROLLBACK;

start TRANSACTION;
INSERT INTO Alunos
VALUES (9,'Inês','PSI',17);
COMMIT;

START TRANSACTION;

INSERT INTO Alunos VALUES (9, 'Inês', 'GPSI', 17);

COMMIT;

START TRANSACTION;

DELETE FROM Disciplinas WHERE id_disciplina = 1;

ROLLBACK;

START TRANSACTION;

UPDATE Alunos SET idade = 18 WHERE nome = 'Ana';

ROLLBACK;

START TRANSACTION;

INSERT INTO Alunos VALUES (10, 'João', 'PSI', 16);

INSERT INTO Alunos VALUES (11, 'Maria', 'GPSI', 17);

COMMIT;

GRANT SELECT ON Alunos TO professor1;

GRANT INSERT ON Alunos TO secretaria;

REVOKE INSERT ON Alunos FROM secretaria;

GRANT SELECT ON Alunos TO 'utilizador_aluno';

GRANT SELECT, INSERT, UPDATE ON Alunos TO 'secretaria';

REVOKE UPDATE
ON Alunos
FROM 'secretaria';

REVOKE ALL PRIVILEGES ON Alunos FROM 'secretaria';

CREATE TABLE Cursos (
    id_curso INT PRIMARY KEY,
    nome_curso VARCHAR(100)
);

INSERT INTO Cursos VALUES
(1, 'PSI'),
(2, 'GPSI'),
(3, 'TGPSI');

ALTER TABLE Cursos ADD coordenador VARCHAR(100);

UPDATE Cursos SET coordenador = 'Prof. Carlos Silva' WHERE id_curso = 1;

DELETE FROM Cursos WHERE id_curso = 3;

CREATE INDEX idx_curso ON Cursos(nome_curso);

CREATE TABLE Funcionarios (
    id_funcionario INT PRIMARY KEY,
    nome VARCHAR(100),
    cargo VARCHAR(50),
    salario DECIMAL(8,2)
);

INSERT INTO Funcionarios VALUES
(1, 'Ana', 'Secretária', 1200),
(2, 'Bruno', 'Técnico', 1100),
(3, 'Carla', 'Gestora', 1500),
(4, 'Daniel', 'Assistente', 1000),
(5, 'Eva', 'Administrativa', 1300);


UPDATE Funcionarios SET salario = 1400 WHERE id_funcionario = 2;

UPDATE Funcionarios SET salario = 1600 WHERE id_funcionario = 3;