create database nerdgames;

use nerdgames;

create table produtos(
nome varchar(255) not null,
id bigint auto_increment primary key,
preco decimal(6,2) not null,
estoque bigint,
categoria varchar(255)  not null);

INSERT INTO produtos (nome, preco, estoque, categoria)
VALUES
("teclado sem fio razer", 670.00, 5, "perifericos"),
("par memoria ram 8gb", 230.00, 7, "hardware"),
("amd ryzen 7", 1200.00, 6, "hardware"),
("gabinete aquario duex", 359.99, 8, "gabinete"),
("monitor gamer 24 polegadas", 899.90, 4, "monitores"),
("mouse gamer logitech g502", 349.90, 10, "perifericos"),
("ssd nvme 1tb kingston", 459.90, 12, "hardware"),
("fonte corsair 650w", 499.90, 6, "fontes");


update produtos set categoria = "perifericos" where id = 5;

select * from produtos where preco > 500;
select * from produtos where preco < 500;





  