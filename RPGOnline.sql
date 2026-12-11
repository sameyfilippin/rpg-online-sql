-- SENAI - Programador Full Stack
-- Disciplina: Banco de Dados
-- Projeto: RPG Online
-- Aluno: Samey Rangel Filippin
-- SQL Server

-- 1. Criacao do banco de dados

CREATE DATABASE RPGOnline;
GO

USE RPGOnline;
GO

-- 2. Tabela de usuarios

CREATE TABLE USUARIOS (
    UsuarioId INT IDENTITY(1,1) NOT NULL,
    Email VARCHAR(255) NOT NULL UNIQUE,
    Senha VARCHAR(255) NOT NULL,

    CONSTRAINT PK_USUARIOS
        PRIMARY KEY (UsuarioId)
);
GO

-- 3. Tabela de classes

CREATE TABLE CLASSES (
    ClasseId INT IDENTITY(1,1) NOT NULL,
    Nome NVARCHAR(100) NOT NULL,
    Descricao NVARCHAR(500) NOT NULL,

    CONSTRAINT PK_CLASSES
        PRIMARY KEY (ClasseId)
);
GO

-- 4. Tabela de habilidades

CREATE TABLE HABILIDADES (
    HabilidadeId INT IDENTITY(1,1) NOT NULL,
    Nome NVARCHAR(100) NOT NULL,

    CONSTRAINT PK_HABILIDADES
        PRIMARY KEY (HabilidadeId)
);
GO

-- 5. Tabela de personagens

CREATE TABLE PERSONAGENS (
    PersonagemId INT IDENTITY(1,1) NOT NULL,
    NomePersonagem NVARCHAR(100) NOT NULL,
    UsuarioId INT NOT NULL,
    ClasseId INT NOT NULL,

    CONSTRAINT PK_PERSONAGENS
        PRIMARY KEY (PersonagemId),

    CONSTRAINT FK_PERSONAGENS_USUARIOS
        FOREIGN KEY (UsuarioId)
        REFERENCES USUARIOS (UsuarioId),

    CONSTRAINT FK_PERSONAGENS_CLASSES
        FOREIGN KEY (ClasseId)
        REFERENCES CLASSES (ClasseId)
);
GO

-- 6. Relacionamento entre classes e habilidades

CREATE TABLE CLASSES_HABILIDADES (
    ClasseId INT NOT NULL,
    HabilidadeId INT NOT NULL,

    CONSTRAINT PK_CLASSES_HABILIDADES
        PRIMARY KEY (ClasseId, HabilidadeId),

    CONSTRAINT FK_CH_CLASSES
        FOREIGN KEY (ClasseId)
        REFERENCES CLASSES (ClasseId),

    CONSTRAINT FK_CH_HABILIDADES
        FOREIGN KEY (HabilidadeId)
        REFERENCES HABILIDADES (HabilidadeId)
);
GO