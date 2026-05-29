create database db_escolaspeak;
use db_escolaspeak;

create table tb_aluno(
	id_aluno int auto_increment primary key,
    nome_aluno varchar(100) not null,
    data_nascimento date not null,
    data_cadastro date not null,
    email_aluno varchar(50) not null,
    telefone char(11) not null,
    cpf_aluno char(14) not null
);

drop table tb_aluno;

describe tb_aluno; 

select * from tb_aluno;

insert into tb_aluno(nome_aluno, data_nascimento, data_cadastro, email_aluno, telefone, cpf_aluno) values
("Sebastião Silva", "1925-09-29", "2026-05-15", "sebastiao@gmail.com", "11984574983", "123.405.209.65"),
("Amanda Maria", "1995-09-29", "2026-05-15", "maria@gmail.com", "11984454983", "153.405.209.65"),
("Souza Fernando", "2000-09-29", "2026-05-15", "souza@gmail.com", "11984574983", "123.489.209.65"),
("Gabriel Soaza" , "1999-04-25", "2026-05-15", "gabriel@gmail.com", "11236547895", "158.156.639.96");

create table tb_professor(
	id_professor int auto_increment primary key,
    nome_professor varchar(100) not null,
    data_nascimento date not null,
    email_professor varchar(50) not null,
    cpf_professor char(14) not null,
    telefone_professor char(11) not null,
    disciplina_professor varchar(30) not null,
    contrato_professor boolean not null
);

select * from tb_professor;

insert into tb_professor(nome_professor, data_nascimento, email_professor, cpf_professor, telefone_professor, disciplina_professor, contrato_professor) values
("Volks Silva", "1955-05-25", "volks@gmail.com", "111.111.111.12", "12345678945" , "Espanhol", true),
("Parma Silva", "1996-02-25", "parma@gmail.com", "111.456.111.12", "12345678945" , "Espanhol", false),
("Bruna Santos", "1997-04-06", "santos@gmail.com", "222.654.455.25", "12365478965", "Inglês", true),
("Gabriel Hover", "2001-05-18", "hover@gmail.com", "555.564.556.65", "11563547894", "Espanhol", false);

create table tb_responsavel(
	id_responsavel int auto_increment primary key,
    nome_responsavel varchar(100) not null,
    cpf_responsavel char(14) not null,
    data_nascimento_responsavel date not null,
    telefone_responsavel char(11) not null,
    endereco_responsavel varchar(100) not null,
    cep_responsavel char(8) not null
);

select * from tb_responsavel;

insert into tb_responsavel(nome_responsavel, cpf_responsavel, data_nascimento_responsavel, telefone_responsavel, endereco_responsavel, cep_responsavel) values
("Gabriel Souza", "444.564.654.66", "1970-04-01", "12345678945", "Rua das floridas 56", "65412369"),
("Leonardo Souza", "434.564.654.66", "1980-07-01", "12345457895", "Rua das acácias 46", "65402369"),
("Rafael Silva", "444.564.654.66", "1989-04-01", "12345674545", "Rua dos romeiros 56", "12312369");

create table tb_curso(
    id_curso int auto_increment primary key,
    nome_curso varchar(50) not null,
    idioma_curso varchar(30) not null,
    nivel_curso varchar(20) not null,
    duracao_curso int not null,
    valor_curso decimal(8,2) not null
);

select * from tb_curso;

insert into tb_curso(nome_curso, idioma_curso, nivel_curso, duracao_curso, valor_curso) values
("Inglês Básico", "Inglês", "Básico", 6, 350.00),
("Inglês Intermediário", "Inglês", "Intermediário", 6, 400.00),
("Espanhol Básico", "Espanhol", "Básico", 6, 350.00),
("Espanhol Avançado", "Espanhol", "Avançado", 12, 500.00);

create table tb_turma(
    id_turma int auto_increment primary key,
    id_curso int not null,
    id_professor int not null,
    horario_turma varchar(20) not null,
    dia_semana varchar(20) not null,
    data_inicio date not null,
    data_fim date not null,
    vagas_turma int not null,
    constraint fk_turma_curso foreign key (id_curso) references tb_curso(id_curso),
    constraint fk_turma_professor foreign key (id_professor) references tb_professor(id_professor)
);

select * from tb_turma;

insert into tb_turma(id_curso, id_professor, horario_turma, dia_semana, data_inicio, data_fim, vagas_turma) values
(1, 3, "08:00-10:00", "Segunda/Quarta", "2026-02-01", "2026-07-31", 15),
(3, 1, "10:00-12:00", "Terça/Quinta", "2026-02-01", "2026-07-31", 12),
(2, 3, "18:00-20:00", "Segunda/Quarta", "2026-02-01", "2026-07-31", 10),
(4, 2, "19:00-21:00", "Terça/Quinta", "2026-02-01", "2026-07-31", 8);

create table tb_pagamento(
    id_pagamento int auto_increment primary key,
    id_aluno int not null,
    id_turma int not null,
    valor_pagamento decimal(8,2) not null,
    data_vencimento date not null,
    data_pagamento date,
    status_pagamento varchar(20) not null,
    forma_pagamento varchar(20) not null,
    constraint fk_pagamento_aluno foreign key (id_aluno) references tb_aluno(id_aluno),
    constraint fk_pagamento_turma foreign key (id_turma) references tb_turma(id_turma)
);

select * from tb_pagamento;

insert into tb_pagamento(id_aluno, id_turma, valor_pagamento, data_vencimento, data_pagamento, status_pagamento, forma_pagamento) values
(1, 1, 350.00, "2026-06-01", "2026-05-28", "pago", "pix"),
(2, 3, 400.00, "2026-06-01", null, "pendente", "boleto"),
(3, 2, 350.00, "2026-06-01", "2026-05-20", "pago", "cartão"),
(4, 4, 500.00, "2026-06-01", null, "pendente", "pix");