create database db_clinica_odontologica;
use db_clinica_odontologica;

create table tb_dentista(
	id_dentista int auto_increment primary key,
    nome_dentista varchar(50) not null,
    cro_dentista varchar(10) not null,
    telefone_dentista char(14) not null,
    endereco_dentista varchar(100) not null,
    especialidade_dentista varchar(100) not null,
    estado_civil_dentista enum("casado(a)", "solteiro(a)", "divorciado(a)", "viuvo(a)") not null,
    data_admissao_dentista date not null,
    data_nascimento_dentista date not null,
    email_dentista varchar(100) not null
);


create table tb_paciente(
	id_paciente int auto_increment primary key,
    nome_paciente varchar(100) not null,
    cpf_paciente char(14) not null,
    telefone_paciente char(14),
    endereco_paciente varchar(100) not null,
    genero_paciente enum("m", "f", "outro(a)") not null,
    data_nascimento_paciente date not null,
    email_paciente varchar(100) not null,
    convenio_paciente varchar(100) not null,
    obs_paciente varchar(255) not null,
    data_cadastro_paciente date not null
);

create table tb_consulta(
	id_consulta int auto_increment primary key,
    id_dentista int,
    id_paciente int,
    data_consulta datetime not null,
    procedimento varchar(100) not null
);


create table tb_sala(
	id_sala int auto_increment primary key,
    numero_sala int not null,
    tipo_sala varchar(100) not null
);

describe tb_paciente;

insert into tb_paciente(nome_paciente, cpf_paciente, telefone_paciente, endereco_paciente, genero_paciente, data_nascimento_paciente, email_paciente, convenio_paciente, obs_paciente, data_cadastro_paciente) values 
("Rafael Rodrigues", "12345678912345", "11236547892541", "Rua dos Magos", "m", "1980-05-01", "irineu@gmail.com", "Amil", "Sem observações", "2026-05-21"),
("Fabiola Silva", "12345679954123", "11236547795421", "Rua da Lapa", "f", "1980-02-21", "silva@gmail.com", "Metlife", "Sem observasções", "2026-05-21"),
("Fabiola", "12345679954123", "112365478795421", "Rua da Lapa", "f", "1988-02-21", "silva2@gmail.com", "Metlife", "Sem observasções", "2026-05-21"),
("Marcos Silva", "12345569954123", "112365478795421", "Rua das Rosas", "outro(a)", "1983-02-21", "marcos@gmail.com", "Cruzeiro do Sul", "Sem observasções", "2026-05-21"),
("Kainan", "12345679956123", "112312478795421", "Rua da Escola", "m", "1999-02-21", "kainan@gmail.com", "Metlife", "Sem observasções", "2026-05-21"),
("Maria Silva", "12345679954123", "112365478795621", "Rua da Sala", "outro(a)", "1980-06-21", "maria@gmail.com", "Amil", "Sem observasções", "2026-05-21"),
("Silva Raquel", "12345665954123", "115665478795421", "Rua da Galia", "m", "1977-02-21", "silva2@gmail.com", "Metlife", "Sem observasções", "2026-05-21"),
("Costa Silva", "12345679954123", "112365478795421", "Rua da Escola", "m", "1992-02-21", "costa@gmail.com", "Cruzeiro do Sul", "Sem observasções", "2026-05-21"),
("Fabio Silva", "12345679954123", "112365478795421", "Rua das Dores", "m", "1980-02-21", "silva@gmail.com", "Metlife", "Sem observasções", "2026-05-21"),
("Costa Neto", "12345679954123", "112365478795421", "Rua da Lapa", "m", "1980-02-21", "silva@gmail.com", "Metlife", "Sem observasções", "2026-05-21"),
("Jaiane", "12345679954123", "112365478795421", "Rua da Lapa", "f", "1980-02-21", "silva@gmail.com", "Metlife", "Sem observasções", "2026-05-21"),
("Soares", "12345679954123", "112365478795421", "Rua da Cerqueira", "outro(a)", "2000-02-21", "silva@gmail.com", "Metlife", "Sem observasções", "2026-05-21");

insert into tb_dentista(nome_dentista, cro_dentista, telefone_dentista, endereco_dentista, especialidade_dentista, estado_civil_dentista, data_admissao_dentista, data_nascimento_dentista, email_dentista) values
("Souza", "1232056", "11236547894512", "Rua da Gália", "Odontologia", "casado(a)", "2026-02-26", "1980-02-21", "rafael@gmai.com"),
("Rubens Souza", "123455", "11236547894512", "Rua da Lapa", "Radiologia", "solteiro(a)", "2026-02-26", "2000-02-21", "rafael@gmai.com"),
("Rafael Silva", "130456", "11236547894512", "Rua da Galia", "Odontologia", "casado(a)", "2026-02-26", "1980-02-21", "rafael@gmai.com"),
("Cristiano", "123456", "11236547894512", "Rua da Dentania", "Odontologia", "divorciado(a)", "2026-02-26", "1985-02-21", "cristiano@gmai.com"),
("Tobias", "598456", "11236547894512", "Rua da Escola", "Odontologia", "casado(a)", "2026-02-26", "1980-08-21", "tobias@gmai.com");


insert into tb_sala(numero_sala, tipo_sala) values
(2, "Radiologia");

insert into tb_consulta(id_dentista, id_paciente, data_consulta, procedimento) values
(6, 6, "2026-05-21-21:59", "Odontologia"),
(7, 7, "2026-05-21-22:59", "Radiologia"),
(8, 8, "2026-05-21-21:00", "Odontologia"),
(9, 9, "2026-05-21-14:00", "Radiologia"),
(10, 10, "2026-05-21-15:00", "Odontologia");

select * from tb_dentista;
select * from tb_paciente;
select * from tb_sala;
select * from tb_consulta;

