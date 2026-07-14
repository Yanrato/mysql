create database db_farmacia_bem_estar;

use db_farmacia_bem_estar;

CREATE TABLE tb_categorias (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    categoria VARCHAR(255) NOT NULL,
    uso VARCHAR(255) NOT NULL
);
INSERT INTO tb_categorias (categoria, uso)
VALUES
("Medicamentos", "Tratamento de doenças e sintomas"),
("Higiene Pessoal", "Cuidados com limpeza e bem-estar"),
("Cosméticos", "Beleza e cuidados estéticos"),
("Suplementos", "Reposição de vitaminas e nutrientes"),
("Infantil", "Produtos para bebês e crianças");

CREATE TABLE tb_produtos (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(255) NOT NULL,
    fabricante VARCHAR(255),
    preco DECIMAL(10,2),
    quantidade INT,
    categoria_id BIGINT,
    FOREIGN KEY (categoria_id) REFERENCES tb_categorias(id)
);
INSERT INTO tb_produtos (nome, fabricante, preco, quantidade, categoria_id)
VALUES
("Dipirona 500mg", "Medley", 12.90, 100, 1),
("Paracetamol 750mg", "EMS", 15.50, 80, 1),
("Sabonete Líquido", "Nivea", 18.90, 50, 2),
("Shampoo Anticaspa", "Head & Shoulders", 29.90, 40, 2),
("Protetor Solar FPS 60", "Neutrogena", 59.90, 30, 3),
("Vitamina C 1g", "Cimed", 35.90, 60, 4),
("Whey Protein 900g", "Growth", 99.90, 20, 4),
("Fralda Infantil P", "Pampers", 45.90, 70, 5);

SELECT 
    *
FROM
    tb_produtos
WHERE
    preco > 50;

SELECT 
    *
FROM
    tb_produtos
WHERE
    preco BETWEEN 5 AND 60;
    
SELECT 
    *
FROM
    tb_produtos
WHERE
    nome LIKE '%C%';

SELECT *
FROM tb_produtos
INNER JOIN tb_categorias
ON tb_produtos.categoria_id = tb_categorias.id;

SELECT *
FROM tb_produtos
INNER JOIN tb_categorias
ON tb_produtos.categoria_id = tb_categorias.id
where categoria like "cosmeticos";
 