/*
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
Permissoes possuem os seguintes níveis
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
	1-Permissão por sistema/modulo (acesso.permissoes)
		2-Permissão por cliente (sessao_cliente)
			3-Permissão específica (nivel de tabela)
			
Usuários que acessam os módulos de administração possuem CPF do banco
Usuários que acessam os módulos publicos, acessam como visitante

visitante ------- Pessoa IFRS
postgres -------- Pessoa IFRS
*/

--drop schema if exists gpa cascade;
--create schema gpa;


-- Cadastra todos os sistemas existentes (apenas um agrupador)
create table permissao.sistema
(
	-----------------------------------------------------------------------------------
	dh_alteracao timestamp with time zone not null,
	id_sessao_alt bigint not null,
	-----------------------------------------------------------------------------------
	id bigserial not null,
    nm_sistema character varying not null,
    primary key (id),
	foreign key (id_sessao_alt) references comum.sessao (id),
	unique (nm_sistema)
);

create index on permissao.sistema (dh_alteracao);
create index on permissao.sistema (id_sessao_alt);

create unique index on permissao.sistema (nm_sistema);


-- Essa tabela identifica quais serao os clientes do sistema
-- Os clientes podem ser PF e PJ
create table permissao.cliente
(
	-----------------------------------------------------------------------------------
	dh_alteracao timestamp with time zone not null,
	id_sessao_alt bigint not null,
	-----------------------------------------------------------------------------------
	id bigint not null, --@@@@@@@ heranca
	nm_logo character varying not null,
	primary key (id),
	foreign key (id) references cadunico.pessoa (id),
	foreign key (id_sessao_alt) references comum.sessao (id)
);

create index on permissao.cliente (dh_alteracao);
create index on permissao.cliente (id_sessao_alt);


create table permissao.unidade
(
	-----------------------------------------------------------------------------------
	dh_alteracao timestamp with time zone not null,
	id_sessao_alt bigint not null,
	-----------------------------------------------------------------------------------
	id bigserial not null,
	id_cliente bigint not null,
	nm_unidade character varying not null,
	cd_unidade character varying,
	cd_inep character varying,
	vr_coord_geo point,
	ed_registro_academico utl.dm_email,
	primary key (id),
	foreign key (id_cliente) references permissao.cliente (id),
	foreign key (id_sessao_alt) references comum.sessao (id),
	unique (cd_unidade) 
);

create index on permissao.unidade (dh_alteracao);
create index on permissao.unidade (id_sessao_alt);

create index on permissao.unidade (id_cliente);
create index on permissao.unidade (nm_unidade);
create index on permissao.unidade (cd_inep);


create table permissao.usuario
(
	-----------------------------------------------------------------------------------
	dh_alteracao timestamp with time zone not null,
	-----------------------------------------------------------------------------------
	id bigserial not null,
	id_pessoa bigint not null,
	cd_usuario character varying not null, -- nome do usuario de banco de dados
	fg_ativo boolean not null,
	dh_confirmacao timestamp with time zone, -- Confirmou e-mail?
	dh_1acesso timestamp with time zone, -- Primeiro acesso
	primary key (id),
	foreign key (id_pessoa) references cadunico.pessoa (id),
	unique (cd_usuario)
);

create index on permissao.usuario (dh_alteracao);

create index on permissao.usuario (id_pessoa);
create index on permissao.usuario (cd_usuario);
create index on permissao.usuario (fg_ativo);
create index on permissao.usuario (dh_confirmacao);
create index on permissao.usuario (dh_1acesso);


create table permissao.usuario_unidade
(
	-----------------------------------------------------------------------------------
	dh_alteracao timestamp with time zone not null,
	id_sessao_alt bigint not null,
	-----------------------------------------------------------------------------------
	id bigserial not null,
	id_usuario bigint not null,
	id_cliente bigint not null,
	id_unidade bigint not null,
	primary key (id),
	foreign key (id_usuario) references permissao.usuario (id),
	foreign key (id_cliente) references permissao.cliente (id),
	foreign key (id_unidade) references permissao.unidade (id),
	--foreign key (id_sessao_alt) references comum.sessao (id),
	unique (id_usuario, id_cliente, id_unidade)
);

create index on permissao.usuario_unidade (dh_alteracao);
create index on permissao.usuario_unidade (id_sessao_alt);

create index on permissao.usuario_unidade (id_usuario);
create index on permissao.usuario_unidade (id_cliente);
create index on permissao.usuario_unidade (id_unidade);


create table permissao.perfil
(
	-----------------------------------------------------------------------------------
	dh_alteracao timestamp with time zone not null,
	id_sessao_alt bigint not null,
	-----------------------------------------------------------------------------------
    id bigserial not null,
	id_sistema bigint not null,
    nm_perfil character varying not null,
    primary key (id),
	foreign key (id_sistema) references permissao.sistema (id),
	foreign key (id_sessao_alt) references comum.sessao (id),
	unique (id_sistema, nm_perfil)
);

create index on permissao.perfil (dh_alteracao);
create index on permissao.perfil (id_sessao_alt);

create unique index on permissao.perfil (id_sistema);
create unique index on permissao.perfil (nm_perfil);

-- Impede que um usuário acesse um conjunto de modulos sem autorização
create table permissao.usuario_perfil
(
	-----------------------------------------------------------------------------------
	dh_alteracao timestamp with time zone not null,
	id_sessao_alt bigint not null,
	-----------------------------------------------------------------------------------
	id bigserial not null,
	id_usuario bigint not null,
	id_perfil integer not null,
	primary key (id_usuario, id_perfil),
	foreign key (id_usuario) references permissao.usuario (id),
	foreign key (id_perfil) references permissao.perfil (id),
	foreign key (id_sessao_alt) references comum.sessao (id),
	unique (id_usuario, id_perfil)
);

create index on permissao.usuario_perfil (dh_alteracao);
create index on permissao.usuario_perfil (id_sessao_alt);

create index on permissao.usuario_perfil (id);
create index on permissao.usuario_perfil (id_usuario);
create index on permissao.usuario_perfil (id_perfil);

create table permissao.modulo
(
	-----------------------------------------------------------------------------------
	dh_alteracao timestamp with time zone not null,
	id_sessao_alt bigint not null,
	-----------------------------------------------------------------------------------
    id bigserial not null,
	id_sistema integer not null,
    nm_modulo character varying not null,
    lk_modulo character varying not null,
	fg_externo boolean not null,
    primary key (id),
	foreign key (id_sistema) references permissao.sistema (id),
	foreign key (id_sessao_alt) references comum.sessao (id)
);

create index on permissao.modulo (dh_alteracao);
create index on permissao.modulo (id_sessao_alt);

create index on permissao.modulo (id_sistema);
create index on permissao.modulo (nm_modulo);
create index on permissao.modulo (lk_modulo);
create index on permissao.modulo (fg_externo);

create table permissao.icone
(
	-----------------------------------------------------------------------------------
	dh_alteracao timestamp with time zone not null,
	id_sessao_alt bigint not null,
	-----------------------------------------------------------------------------------
	id bigserial not null,
    nm_icone character varying not null,
    primary key (id),
	foreign key (id_sessao_alt) references comum.sessao (id),
	unique (nm_icone)
);

create index on permissao.icone (dh_alteracao);
create index on permissao.icone (id_sessao_alt);

create index on permissao.icone (nm_icone);

create table permissao.modulo_acao
(
	-----------------------------------------------------------------------------------
	dh_alteracao timestamp with time zone not null,
	id_sessao_alt bigint not null,
	-----------------------------------------------------------------------------------
    id bigserial not null,
    id_modulo integer not null,
	id_acao integer not null,
	ds_acao character varying not null,
    id_icone integer,
    primary key (id_modulo, id_acao),
	foreign key (id_modulo) references permissao.modulo (id),
    foreign key (id_icone) references permissao.icone (id),
	foreign key (id_sessao_alt) references comum.sessao (id)
);

create index on permissao.modulo_acao (dh_alteracao);
create index on permissao.modulo_acao (id_sessao_alt);

create index on permissao.modulo_acao (id); --###### nao é pk
create index on permissao.modulo_acao (id_modulo); -- Para filtro unico
create index on permissao.modulo_acao (id_acao); -- Para filtro unico
create index on permissao.modulo_acao (ds_acao);
create index on permissao.modulo_acao (id_icone);

create table permissao.permissao
(
	-----------------------------------------------------------------------------------
	dh_alteracao timestamp with time zone not null,
	id_sessao_alt bigint not null,
	-----------------------------------------------------------------------------------
    id bigserial not null,
    id_perfil integer not null,
    id_modulo integer not null,
	id_acao integer not null,
    primary key (id),
	foreign key (id_perfil)	references permissao.perfil (id),
    foreign key (id_modulo, id_acao) references permissao.modulo_acao (id_modulo, id_acao),
	foreign key (id_sessao_alt) references comum.sessao (id),
	unique (id_perfil, id_modulo, id_acao)
);

create index on permissao.permissao (dh_alteracao);
create index on permissao.permissao (id_sessao_alt);

create index on permissao.permissao (id_perfil);
create index on permissao.permissao (id_modulo);
create index on permissao.permissao (id_acao);

create table permissao.menu -- @autorelacionamento
(
	-----------------------------------------------------------------------------------
	dh_alteracao timestamp with time zone not null,
	id_sessao_alt bigint not null,
	-----------------------------------------------------------------------------------
	id bigserial not null,
	--id_sistema integer not null,
	id_menu integer,
	nm_menu character varying,
	id_modulo integer,
	od_menu integer not null,
	primary key (id),
	--foreign key (id_sistema) references permissao.sistema (id),
	foreign key (id_menu) references permissao.menu (id),
	foreign key (id_modulo) references permissao.modulo (id),
	foreign key (id_sessao_alt) references comum.sessao (id),
	check ((nm_menu is null and id_modulo is not null) or 
		   (nm_menu is not null and id_modulo is null)),
	check (id <> coalesce(id_menu, 0)), -- @impede que o filho seja pai dele mesmo
	check (od_menu > 0)
);

create index on permissao.menu (dh_alteracao);
create index on permissao.menu (id_sessao_alt);

--create index on permissao.menu (id_sistema);
create index on permissao.menu (id_modulo);
create index on permissao.menu (id_menu);

create unique index on permissao.menu (coalesce(id_menu, 0), od_menu); --######## Evita que tenha-se 2 registros com a mesma ordem
create unique index on permissao.menu (id, coalesce(id_menu, 0)); 	 --######## Evita que tenha-se 2 roots para a mesma arvore de um sistema

