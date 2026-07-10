create database rh_fofinho;
use rh_fofinho;
create table colaboradores(
nome VARCHAR(255) not null,
 cpf bigint primary KEY,
 salario decimal(6,2) not null,
 cargo varchar(255) not null,
 data_admissao date not null);
insert into colaboradores values("Pedro", 1234, 2300.99, "estoquista", "2020-07-24"),
("Guilherme", 3456, 1200.00, "malabarista", "2018-05-12"),
("José",5678, 4500.20, "data analytics", "2017-08-31"),
("Amanda", 1954, 5000, "scrum master", "2022-09-04"),
("Gessika", 3542, 2500, "estagiaria", "2026-05-22");


UPDATE colaboradores SET salario = 1500 WHERE cpf = 3542;


select * from colaboradores where salario < 2000;
select * from colaboradores where salario > 2000;


 




