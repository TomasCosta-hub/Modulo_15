use loja_ford;

CREATE TABLE Moradas_Cliente (
    id_morada INT PRIMARY KEY,
    morada VARCHAR(100),
    codigo_postal VARCHAR(10),
    id_cliente INT,
    FOREIGN KEY (id_cliente)
    REFERENCES Clientes(id_cliente)
);

CREATE TABLE Historico_Cliente (
    id_historico INT PRIMARY KEY,
    descricao VARCHAR(100),
    data_registo DATE,
    id_cliente INT,
    FOREIGN KEY (id_cliente)
    REFERENCES Clientes(id_cliente)
);

CREATE TABLE Contactos_Cliente (
    id_contacto INT PRIMARY KEY,
    tipo_contacto VARCHAR(20),
    contacto VARCHAR(50),
    id_cliente INT,
    FOREIGN KEY (id_cliente)
    REFERENCES Clientes(id_cliente)
);

INSERT INTO Contactos_Cliente
VALUES (5,'Telemóvel','914567890',2);

INSERT INTO Contactos_Cliente
VALUES (6,'Email','cliente3@email.pt',3);

ALTER TABLE Contactos_Cliente
ADD data_criacao DATE;

ALTER TABLE Contactos_Cliente
ADD ativo CHAR(1);
 
ALTER TABLE Contactos_Cliente
ADD origem VARCHAR(50);

UPDATE Contactos_Cliente
SET contacto='ana.novo@email.pt'
WHERE id_contacto=2;

UPDATE Contactos_Cliente
SET ativo='S';

UPDATE Contactos_Cliente
SET observacoes='Contacto atualizado'
WHERE id_contacto=1;

DELETE FROM Contactos_Cliente
WHERE tipo_contacto='Email';

DELETE FROM Contactos_Cliente
WHERE id_cliente=2;

DELETE FROM Contactos_Cliente
WHERE observacoes IS NULL;

ALTER TABLE Contactos_Cliente
DROP COLUMN ativo;

ALTER TABLE Contactos_Cliente
DROP COLUMN origem;

ALTER TABLE Contactos_Cliente
DROP COLUMN data_criacao;

START TRANSACTION;

INSERT INTO Contactos_Cliente
VALUES (8,'Telefone','915555555',1);

COMMIT;

start TRANSACTION;

UPDATE Contactos_Cliente
SET contacto='916666666'
WHERE id_contacto=1;

ROLLBACK;

START TRANSACTION;

INSERT INTO Contactos_Cliente
VALUES (9,'Telefone','917777777',2);

INSERT INTO Contactos_Cliente
VALUES (10,'Email','cliente2@email.pt',2);

COMMIT;

GRANT SELECT
ON Clientes
TO operador;

GRANT INSERT
ON Contactos_Cliente
TO assistente;

REVOKE UPDATE
ON Contactos_Cliente
FROM gestor;

GRANT INSERT
ON Contactos_Cliente
TO 'assistente'; 

DROP TABLE Moradas_Cliente;

DROP TABLE Historico_Cliente;
