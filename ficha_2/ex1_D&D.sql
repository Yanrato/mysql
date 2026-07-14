CREATE DATABASE db_generation_game_online;

USE db_generation_game_online;

CREATE TABLE tb_classes(
	id BIGINT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(255) NOT NULL,
    forca INT,
    inteligencia INT
);

CREATE TABLE tb_personagens(
	id BIGINT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(255) NOT NULL,
    ataque INT,
    defesa INT,
    nivel INT,
    classe_id BIGINT,
    FOREIGN KEY (classe_id) REFERENCES tb_classes(id)
);

INSERT INTO tb_classes(nome, forca, inteligencia)
VALUES
("Guerreiro", 18, 8),
("Mago", 5, 20),
("Arqueiro", 10, 12),
("Clérigo", 12, 15),
("Ladino", 8, 14);

INSERT INTO tb_personagens(nome, ataque, defesa, nivel, classe_id)
VALUES
("Thorin", 2500, 1800, 25, 1),
("Arthas", 2800, 2200, 30, 1),
("Merlin", 3200, 1200, 28, 2),
("Morgana", 2900, 1400, 26, 2),
("Legolas", 2400, 1700, 24, 3),
("Caitlyn", 2100, 1300, 22, 3),
("Cedric", 1800, 1600, 20, 4),
("Carlos", 1900, 1100, 18, 5);

SELECT * FROM tb_personagens
WHERE ataque > 2000;

SELECT * FROM tb_personagens
WHERE defesa BETWEEN 1000 AND 2000;

SELECT * FROM tb_personagens
WHERE nome LIKE "%C%";

SELECT
	tb_personagens.nome AS Personagem,
    tb_personagens.ataque,
    tb_personagens.defesa,
    tb_personagens.nivel,
    tb_classes.nome AS Classe
FROM tb_personagens
INNER JOIN tb_classes
ON tb_personagens.classe_id = tb_classes.id;

SELECT
	tb_personagens.nome AS Personagem,
    tb_personagens.ataque,
    tb_personagens.defesa,
    tb_personagens.nivel,
    tb_classes.nome AS Classe
FROM tb_personagens
INNER JOIN tb_classes
ON tb_personagens.classe_id = tb_classes.id
WHERE tb_classes.nome = "Arqueiro";