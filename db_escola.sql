create database db_banco_escola;
use db_banco_escola;


create table Aluno(
	id_aluno int auto_increment primary key,
    nome_aluno varchar(100) not null,
    data_nasc date not null,
    genero enum ("f", "m", "outro") not null,
    data_cadastro date not null
);

describe Aluno; /* Exibe a estrutura da tabela */

select * from Curso; /* Exibe todos os dados da tabela e estrutura */

/* Criação da tabela curso*/

create table Curso(
	id_curso int auto_increment primary key,
    nome_curso varchar(50) not null,
    descricao varchar(100) not null,
    data_cadastro date not null,
    valor_curso decimal(7,2) not null
);

insert into Aluno(nome_aluno, data_nasc, genero, data_cadastro) values
("Matheus Araújo", "1985-08-04", "m", "2026-05-18"),
("Ana", "2000-10-04", "f", "2026-05-18");

insert into Curso(nome_curso, descricao, data_cadastro, valor_curso) values
("Back-End com Java", "Curso voltado para aprofundamento da Linguagem Java", "2026-05-20", 3200.00);

Alter table Aluno /* Altera a estrutura da tabela */
add column email_aluno varchar(50) not null 
default "sem_email@exemplo.com";

Alter table Curso
add column carga_horaria varchar(50) not null
default "60h";

/* Deletar coluna */
Alter table Curso drop column carga_horaria;

Update Curso
set carga_horaria = 40
where id_curso = 1;

Update Curso
set carga_horaria = "200h"
where id_curso = 6;

delete from Curso
where id_curso = 2;

/* Criar tabela professor - 8 atributos - 5 registros*/

create table Professor(
	id_professor int auto_increment primary key,
    nome_professor varchar(50) not null,
    data_nascimento date not null,
    data_cadastro date not null,
    cpf_professor char(14) not null,
    endereco varchar(100) not null,
    escola varchar(50) not null,
    turma varchar(50) not null
);

describe Professor;

delete from Professor;

select * from Professor;

insert into Professor(nome_professor, data_nascimento, data_cadastro, cpf_professor, endereco, escola, turma) values
("Ricardo Souza", "1970-05-05", "2026-05-20", "12345678952450", "Rua dos Alfinetes", "Hogwarts", "Sonserina"),
("Felipe Carlos", "1975-07-12", "2026-05-20", "12345678951452", "Rua da Casa", "Escola Teodoro", "Turma manhã"),
("Bruno Silva", "1990-02-25", "2026-05-20", "123.455.789.20", "Rua do Apartamento", "Escola João XX", "Turma de Java"),
("Carlos Santana", "1987-12-05", "2026-05-20", "123.456.789.45", "Rua das Flores", "Escola Estadual XXI", "Turma de Inglês I"),
("Santiago Carlos", "1970-05-30", "2026-05-20", "123.456.789.12", "Rua das Acácias", "Etec XXI", "Turma de ADS");

alter table Professor
add column salario decimal(6,2)
default 00.00;

Update Professor
set salario = 2200.00
where id_professor = 7;

Update Professor
set salario = 2000.00
where id_professor = 8;

Update Professor
set salario = 2600.00
where id_professor = 9;

Update Professor
set salario = 3000
where id_professor = 10;

Update Professor
set salario = 5000.00
where id_professor = 11;

alter table Professor
add column estado_civil enum("casado(a)", "solteiro(a)", "divorciado(a)")
default "solteiro(a)";

Update Professor
set estado_civil = "casado(a)"
where id_professor = 11;

describe aluno;
describe curso;
describe professor;
select * from professor;
select * from curso;
select * from aluno;

create table matricula(
	id_matricula int auto_increment primary key,
    id_aluno int,
    id_curso int,
    data_matricula date not null,
    valor_matricula decimal(7,2) not null,
    status_matricula enum("ativa", "concluida", "cancelada", "trancada") not null,
    status_pagamento enum("pago", "pendente", "em atraso") not null
);

drop table matricula;


describe matricula;
select * from matricula;

insert into matricula(id_aluno, id_curso, data_matricula, valor_matricula, status_matricula, status_pagamento) values
("2", "4", "2026-05-21", 500.00, "ativa", "pago"),
("3", "5", "2026-04-21", 500.00, "concluida", "pendente"),
("4", "6", "2026-01-21", 500.00, "trancada", "pendente"),
("5", "3", "2026-04-21", 500.00, "ativa", "pago");

select * from matricula
where id_curso = 3;

alter table matricula
add constraint fk_id_aluno foreign key (id_aluno) references aluno (id_aluno);

alter table matricula
add constraint fk_id_curso foreign key (id_curso) references curso (id_curso);

select
	a.nome_aluno,
    a.data_nasc,
    c.nome_curso,
    c.valor_curso,
    m.id_matricula,
    m.data_matricula,
    m.status_matricula,
    m.status_pagamento
		from matricula as m
        inner join aluno as a
        on m.id_aluno = a.id_aluno
        inner join curso as c
        on m.id_curso = c.id_curso;
        
/* matricula - id e valor da matricula, aluno - tudo */
select
	a.*,
    m.id_matricula,
    m.valor_matricula
    from matricula as m
    inner join aluno as a;
    /* */
select 
	m.id_matricula,
    m.valor_matricula,
    a.*
    from matricula as m
    inner join aluno as a;    