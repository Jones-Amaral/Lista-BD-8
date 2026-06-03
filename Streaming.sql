CREATE DATABASE Streaming;
USE Streaming;

CREATE TABLE Plano (
cod_plano INT NOT NULL AUTO_INCREMENT,
nome VARCHAR(20),
valor_mensal DOUBLE,
qtd_perfis INT(2),
PRIMARY KEY (cod_plano));

CREATE TABLE Usuario(
cod_usuario INT NOT NULL AUTO_INCREMENT,
cod_plano INT NOT NULL,
nome VARCHAR(20),
email VARCHAR(50),
senha VARCHAR(30),
data_cadastro DATE,
PRIMARY KEY (cod_usuario),
FOREIGN KEY (cod_plano) REFERENCES Plano(cod_plano)
);

CREATE TABLE Perfil(
cod_perfil INT NOT NULL AUTO_INCREMENT,
nome VARCHAR (50),
tipo VARCHAR (30),
cod_usuario INT,
FOREIGN KEY (cod_usuario) REFERENCES Usuario(cod_usuario),
PRIMARY KEY (cod_perfil)
);

CREATE TABLE Categoria(
cod_categoria INT NOT NULL AUTO_INCREMENT,
nome VARCHAR(50),
PRIMARY KEY (cod_categoria)
);

CREATE TABLE Conteudo (
cod_conteudo INT NOT NULL AUTO_INCREMENT,
titulo VARCHAR(30),
ano_lancamento INT(4),
classificacao VARCHAR(10),
duracao INT,
cod_categoria INT,
PRIMARY KEY (cod_conteudo),
FOREIGN KEY (cod_categoria) REFERENCES Categoria(cod_categoria)
);

CREATE TABLE Filme(
cod_conteudo INT NOT NULL,
diretor VARCHAR(60),
PRIMARY KEY (cod_conteudo),
FOREIGN KEY (cod_conteudo) REFERENCES Conteudo(cod_categoria) 
);

CREATE TABLE Serie(
cod_conteudo INT NOT NULL,
qnt_temporadas INT,
PRIMARY KEY (cod_conteudo),
FOREIGN KEY (cod_conteudo) REFERENCES Conteudo(cod_conteudo) 
);

CREATE TABLE Ator(
cod_ator INT NOT NULL AUTO_INCREMENT,
nome VARCHAR(100),
nacionalidade VARCHAR(50),
PRIMARY KEY (cod_ator)
);

CREATE TABLE Conteudo_Ator(
cod_conteudo INT NOT NULL,
cod_ator INT NOT NULL,
personagem VARCHAR (100),
PRIMARY KEY (cod_conteudo,cod_ator),
FOREIGN KEY (cod_conteudo) REFERENCES Conteudo(cod_conteudo),
FOREIGN KEY (cod_ator) REFERENCES Ator(cod_ator)
);

CREATE TABLE Visualizacao(
cod_visualizacao INT NOT NULL AUTO_INCREMENT,
cod_perfil INT NOT NULL,
cod_conteudo INT NOT NULL,
data_visualizacao DATE,
tempo_assistido INT,
PRIMARY KEY (cod_visualizacao),
FOREIGN KEY (cod_perfil) REFERENCES Perfil(cod_perfil),
FOREIGN KEY (cod_conteudo) REFERENCES Conteudo(cod_conteudo)
);

CREATE TABLE Avaliacao(
cod_perfil INT NOT NULL,
cod_conteudo INT NOT NULL,
nota INT,
comentario VARCHAR(250),
data_avaliacao DATE,
PRIMARY KEY (cod_perfil, cod_conteudo),
FOREIGN KEY (cod_perfil) REFERENCES Perfil(cod_perfil),
FOREIGN KEY (cod_conteudo) REFERENCES Conteudo(cod_conteudo)
);
