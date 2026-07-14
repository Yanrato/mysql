create database escola_cansada;

use escola_cansada;

create table alunos(
ra bigint auto_increment primary key,
nome varchar(255) not null,
nota decimal(3,1),
turma varchar(255) not null,
idade bigint not null
);
INSERT INTO alunos (nome, nota, turma, idade)
VALUES
("Pedro", 10.0, "4 A", 13),
("Amanda", 9.5, "4 A", 12),
("Lucas", 8.7, "4 B", 13),
("Mariana", 7.8, "5 A", 14),
("João", 6.5, "5 B", 15),
("Beatriz", 9.2, "6 A", 11),
("Gabriel", 5.9, "6 B", 12),
("Sophia", 8.4, "7 A", 13);

select * from alunos where nota > 7;
select * from alunos where nota < 7;

update alunos set idade = 14 where ra = 8;