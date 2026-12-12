CREATE DATABASE RPG;

USE RPG

CREATE TABLE USUARIOS (
UsuarioId INT IDENTITY(1,1) PRIMARY KEY,
Email VARCHAR(150) NOT NULL UNIQUE,
Senha VARCHAR(255) NOT NULL
);
CREATE TABLE  CLASSES (
ClasseId INT IDENTITY(1,1) PRIMARY KEY,
Nome VARCHAR(50) NOT NULL UNIQUE,
Descricao VARCHAR(255)
);
CREATE TABLE HABILIDADES (
HabilidadeId INT IDENTITY(1,1) PRIMARY KEY,
Nome VARCHAR(50) NOT NULL UNIQUE
);
CREATE TABLE PERSONAGENS (
PersonagemId   INT IDENTITY(1,1) PRIMARY KEY,
NomePersonagem VARCHAR(50) NOT NULL UNIQUE,
UsuarioId      INT NOT NULL FOREIGN KEY REFERENCES USUARIOS(UsuarioId),
ClasseId       INT NOT NULL FOREIGN KEY REFERENCES CLASSES(ClasseId)
);
CREATE TABLE CLASSES_HABILIDADES (
ClasseId     INT NOT NULL FOREIGN KEY REFERENCES CLASSES(ClasseId),
HabilidadeId INT NOT NULL FOREIGN KEY REFERENCES HABILIDADES(HabilidadeId),
PRIMARY KEY (ClasseId, HabilidadeId)
);
GO

INSERT INTO USUARIOS (Email, Senha)
VALUES ('Daniel@email.com', 'senha123'),
       ('Nicolas@email.com', 'senha456');
INSERT INTO CLASSES (Nome, Descricao)
VALUES ('Duro', 'Especialista em combate'),
       ('Mago', 'Especialista em magia');
INSERT INTO HABILIDADES (Nome)
VALUES ('Magia'),
       ('Agilidade'),
       ('Misterio');
INSERT INTO PERSONAGENS (NomePersonagem, UsuarioId, ClasseId)
VALUES ('Thor', 1, 1),
       ('Hardgirl', 2, 2);
INSERT INTO CLASSES_HABILIDADES (ClasseId, HabilidadeId)
VALUES (1, 1),  -- Duro: Agilidade
       (1, 3),  -- Duro: Misterio
       (2, 2),  -- Mago: Magia
       (2, 3);  -- Mago: Misterio
GO

SELECT P.NomePersonagem,
       U.Email,
       C.Nome AS Classe,
       H.Nome AS Habilidade
FROM PERSONAGENS P
INNER JOIN USUARIOS U             ON U.UsuarioId = P.UsuarioId
INNER JOIN CLASSES C              ON C.ClasseId = P.ClasseId
LEFT JOIN CLASSES_HABILIDADES CH  ON CH.ClasseId = C.ClasseId
LEFT JOIN HABILIDADES H           ON H.HabilidadeId = CH.HabilidadeId
ORDER BY P.NomePersonagem, H.Nome;