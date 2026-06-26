USE loja_ford;

CREATE TABLE Clientes (
    id_cliente INT PRIMARY KEY,
    nome VARCHAR(50),
    cidade VARCHAR(30)
);

CREATE TABLE Produtos (
    id_produto INT PRIMARY KEY,
    descricao VARCHAR(100),
    preco DECIMAL(8,2)
);

CREATE TABLE Funcionarios (
    id_funcionario INT PRIMARY KEY,
    nome VARCHAR(50),
    salario DECIMAL(10,2)
);

CREATE TABLE Cursos (
    id_curso INT PRIMARY KEY,
    nome_curso VARCHAR(100),
    duracao INT
);
 
ALTER TABLE Funcionarios ADD idade INT;

ALTER TABLE Cursos DROP COLUMN duracao;

CREATE INDEX idx_nome_funcionario ON Funcionarios(nome);

CREATE INDEX idx_preco ON Produtos(preco);

CREATE INDEX idx_descricao ON Produtos(descricao);

DROP TABLE Cursos;

DROP INDEX idx_preco ON Produtos;

INSERT INTO Clientes VALUES (12, 'Ana', 'Braga');

INSERT INTO Clientes VALUES (13, 'João', 'Porto');

INSERT INTO Clientes VALUES (14, 'Maria', 'Lisboa');

INSERT INTO Produtos VALUES (15, 'Teclado', 29.99);

INSERT INTO Produtos VALUES (16, 'Monitor', 150.00);

INSERT INTO Funcionarios VALUES (1, 'Carlos', 1000.00, 30);

UPDATE Clientes SET nome = 'João Silva' WHERE id_cliente = 13;

UPDATE Produtos SET preco = 170.00 WHERE descricao = 'Monitor';

DELETE FROM Clientes WHERE id_cliente = 3;

DELETE FROM Produtos WHERE preco < 10;

START TRANSACTION;

UPDATE Funcionarios  SET salario = salario + 100 WHERE id_funcionario = 1;

COMMIT;

START TRANSACTION;

UPDATE Funcionarios SET salario = salario + 100 WHERE id_funcionario = 1;

ROLLBACK;

grant select,update
on clientes 
to 'tomas'@'localhost';

revoke update
on clientes
from 'tomas'@'localhost';

create user 'tomas'@'localhost' identified by '1234';
create user 'Joao'@'localhost' identified by '1234';

create user 'Leonardo'@'%' identified by '1234';