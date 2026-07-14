CREATE DATABASE db_cidade_das_carnes;

USE db_cidade_das_carnes;

CREATE TABLE tb_categorias (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    tipo VARCHAR(255) NOT NULL,
    congelado BOOLEAN
);

INSERT INTO tb_categorias(tipo, congelado)
VALUES
("Ave", TRUE),
("Ave", FALSE),
("Porco", TRUE),
("Porco", FALSE),
("Bovina", TRUE),
("Bovina", FALSE);


CREATE TABLE tb_produtos (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    corte VARCHAR(255) NOT NULL,
    porcionado BOOLEAN,
    preco DECIMAL(5,2) NOT NULL,
    categoria_id BIGINT,
    FOREIGN KEY (categoria_id) REFERENCES tb_categorias(id)
);

INSERT INTO tb_produtos(corte, porcionado, preco, categoria_id)
VALUES
("Picanha", TRUE, 79.90, 5),
("Peito de Frango", TRUE, 18.90, 1),
("Costela Suína", FALSE, 29.90, 3),
("Alcatra", FALSE, 59.90, 6),
("Coxa e Sobrecoxa", TRUE, 14.90, 2);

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
    preco BETWEEN 50 and 150;
    
    SELECT 
    *
FROM
    tb_produtos
WHERE
    corte LIKE '%c%';
    
SELECT 
    *
FROM
    tb_produtos
        INNER JOIN
    tb_categorias ON tb_produtos.categoria_id = tb_categorias.id;

select
* 
from
tb_produtos
inner JOIN
tb_categorias
on tb_produtos.categoria_id = tb_categorias.id
where tb_categorias.id = 2;

