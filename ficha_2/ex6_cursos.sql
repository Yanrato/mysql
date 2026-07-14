CREATE DATABASE db_curso_da_minha_vida;

use db_curso_da_minha_vida;

CREATE TABLE tb_categorias (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    categoria VARCHAR(255) NOT NULL,
    descricao VARCHAR(255)
);

INSERT INTO tb_categorias (categoria, descricao)
VALUES
("Programação", "Cursos de desenvolvimento de software e linguagens de programação"),
("Banco de Dados", "Cursos de SQL, modelagem e gerenciamento de dados"),
("Design", "Cursos de criação visual, UI/UX e ferramentas de design"),
("Marketing", "Cursos de estratégias digitais, vendas e comunicação"),
("Gestão", "Cursos de liderança, negócios e administração");

CREATE TABLE tb_cursos (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(255) NOT NULL,
    instrutor VARCHAR(255),
    valor DECIMAL(10,2),
    carga_horaria INT,
    categoria_id BIGINT,
    FOREIGN KEY (categoria_id) REFERENCES tb_categorias(id)
);

INSERT INTO tb_cursos (nome, instrutor, valor, carga_horaria, categoria_id)
VALUES
("Java para Iniciantes", "Carlos Silva", 750.00, 80, 1),
("Desenvolvimento Web com JavaScript", "Ana Souza", 900.00, 100, 1),
("MySQL e Banco de Dados", "João Oliveira", 650.00, 60, 2),
("Modelagem de Banco de Dados", "Mariana Costa", 850.00, 80, 2),
("UI/UX Design", "Pedro Santos", 550.00, 40, 3),
("Marketing Digital", "Fernanda Lima", 700.00, 50, 4),
("Gestão de Projetos Ágeis", "Lucas Mendes", 1000.00, 80, 5),
("Java Avançado com Spring Boot", "Rafael Almeida", 1200.00, 120, 1);

select
*
from
tb_cursos
where
valor > 500;

select
*
from
tb_cursos
where
valor BETWEEN 600 and 1000;

select
*
from
tb_cursos
where
nome like "%J%";

select
*
from
tb_cursos
inner join
tb_categorias
on categoria_id = tb_categorias.id;

SELECT 
    *
FROM
    tb_cursos
        INNER JOIN
    tb_categorias ON tb_cursos.categoria_id = tb_categorias.id
WHERE
    tb_categorias.categoria LIKE '%Programação%';