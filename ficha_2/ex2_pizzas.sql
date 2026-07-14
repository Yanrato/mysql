CREATE DATABASE db_pizzaria_legal;

USE db_pizzaria_legal;

CREATE TABLE tb_categorias (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    tipo VARCHAR(255) NOT NULL,
    descricao VARCHAR(255)
);

insert into tb_categorias(tipo,descricao)
VALUES
("Tradicional", "Pizzas clássicas e mais populares"),
("Especial", "Pizzas com ingredientes premium"),
("Vegetariana", "Pizzas sem carne"),
("Doce", "Pizzas com recheios doces"),
("Vegana", "Pizzas sem ingredientes de origem animal");

CREATE TABLE tb_pizzas (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(255) NOT NULL,
    ingredientes VARCHAR(255),
    preco DECIMAL(6,2),
    tamanho VARCHAR(20),
    categoria_id BIGINT,
    FOREIGN KEY (categoria_id) REFERENCES tb_categorias(id)
);

INSERT INTO tb_pizzas (nome, ingredientes, preco, tamanho, categoria_id)
VALUES
("Calabresa", "Calabresa, cebola e mussarela", 49.90, "Grande", 1),
("Margherita", "Mussarela, tomate e manjericão", 52.90, "Grande", 1),
("Quatro Queijos", "Mussarela, provolone, parmesão e gorgonzola", 64.90, "Grande", 2),
("Portuguesa", "Presunto, ovos, cebola, ervilha e mussarela", 59.90, "Grande", 2),
("Brócolis", "Brócolis, mussarela e alho", 54.90, "Média", 3),
("Banana com Canela", "Banana, canela e leite condensado", 47.90, "Média", 4),
("Chocolate com Morango", "Chocolate ao leite e morangos", 69.90, "Grande", 4),
("Vegana Supreme", "Tomate, cogumelos, azeitonas e queijo vegano", 62.90, "Grande", 5);

SELECT * FROM tb_pizzas where preco > 45;
SELECT * from tb_pizzas where preco BETWEEN 50 and 100;
SElect * from tb_pizzas where nome like "%m%";

SELECT *
FROM tb_pizzas
INNER JOIN tb_categorias
ON tb_pizzas.categoria_id = tb_categorias.id;

SELECT *
FROM tb_pizzas
INNER JOIN tb_categorias
ON tb_pizzas.categoria_id = tb_categorias.id
WHERE tb_categorias.id = 4;

 