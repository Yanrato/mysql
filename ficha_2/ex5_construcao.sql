CREATE DATABASE db_construindo_vidas;

USE db_construindo_vidas;

CREATE TABLE tb_categorias (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    categoria VARCHAR(255) NOT NULL,
    descricao VARCHAR(255)
);

INSERT INTO tb_categorias (categoria, descricao)
VALUES
("Hidráulica", "Materiais para encanamento, tubos, conexões e registros"),
("Elétrica", "Materiais para instalações elétricas, fios e componentes"),
("Ferramentas", "Ferramentas manuais e equipamentos para construção"),
("Pintura", "Tintas, rolos, pincéis e acessórios para pintura"),
("Construção", "Materiais básicos como cimento, areia e argamassa");


CREATE TABLE tb_produtos(
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(255) NOT NULL,
    fabricante VARCHAR(255),
    preco DECIMAL(6,2) NOT NULL,
    quantidade BIGINT,
    categoria_id BIGINT,
    FOREIGN KEY (categoria_id) REFERENCES tb_categorias(id)
);

INSERT INTO tb_produtos (nome, fabricante, preco, quantidade, categoria_id)
VALUES
("Tubo PVC 25mm", "Tigre", 35.90, 100, 1),
("Torneira de Metal", "Deca", 129.90, 50, 1),
("Fio Elétrico 2,5mm", "Sil", 89.90, 200, 2),
("Furadeira de Impacto", "Bosch", 349.90, 20, 3),
("Martelo Profissional", "Tramontina", 79.90, 60, 3),
("Tinta Acrílica 18L", "Suvinil", 159.90, 30, 4),
("Cimento CP-II 50kg", "Votorantim", 42.90, 150, 5),
("Argamassa AC3 20kg", "Quartzolit", 74.90, 80, 5);

select
*
from
tb_produtos
where 
preco > 100;

select
*
from
tb_produtos
where
preco BETWEEN 70 and 100;

SELECT
*
from
tb_produtos
where
nome like "%c%";

select
*
from
tb_produtos
inner join
tb_categorias
on categoria_id = tb_categorias.id;

select
*
from
tb_produtos
inner join
tb_categorias
on categoria_id = tb_categorias.id
where tb_categorias.id = 1;