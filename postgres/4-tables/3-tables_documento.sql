
--drop schema if exists gdo cascade;
--create schema gdo;

create table documento.arquivo_tipo
(
	-----------------------------------------------------------------------------------
	dh_alteracao timestamp with time zone not null,
	id_sessao_alt bigint not null,
	-----------------------------------------------------------------------------------
	id bigserial not null,
	nm_arquivo_tipo character varying not null,
	tp_arquivo character varying,
	fg_publico boolean not null,
	primary key (id),
	foreign key (id_sessao_alt) references comum.sessao (id)
);

create index on documento.arquivo_tipo (dh_alteracao);
create index on documento.arquivo_tipo (id_sessao_alt);

create index on documento.arquivo_tipo (tp_arquivo);

--=======================================================================================================================================================

create table documento.arquivo
(
	-----------------------------------------------------------------------------------
	dh_alteracao timestamp with time zone not null,
	id_sessao_alt bigint not null,
	-----------------------------------------------------------------------------------
	id bigserial not null,
	id_arquivo_tipo bigint not null,
	id_ultima_versao bigint,
	primary key(id, id_arquivo_tipo),
	foreign key (id_arquivo_tipo) references documento.arquivo_tipo (id),
	foreign key (id_sessao_alt) references comum.sessao (id)
);

create index on documento.arquivo (dh_alteracao);
create index on documento.arquivo (id_sessao_alt);

create index on documento.arquivo (id_arquivo_tipo);
create index on documento.arquivo (id_ultima_versao);

--=======================================================================================================================================================

create table documento.arquivo_versao
(
	-----------------------------------------------------------------------------------
	dh_alteracao timestamp with time zone not null,
	id_sessao_alt bigint not null,
	-----------------------------------------------------------------------------------
	id bigserial not null,
	id_arquivo bigint not null,
	id_arquivo_tipo bigint not null,
	primary key (id),
    foreign key (id_arquivo, id_arquivo_tipo) references documento.arquivo (id, id_arquivo_tipo) on update cascade,
	foreign key (id_sessao_alt) references comum.sessao (id)
);

create index on documento.arquivo_versao (dh_alteracao);
create index on documento.arquivo_versao (id_sessao_alt);

create index on documento.arquivo_versao (id_arquivo);
create index on documento.arquivo_versao (id_arquivo_tipo);
alter table documento.arquivo add foreign key (id_ultima_versao) references documento.arquivo_versao (id) deferrable initially deferred; --@@@@@@@@

--=======================================================================================================================================================

/*
A herança precisa ser excludente: ou um, ou outro. Caso contrario o pai terá dois registros com o mesmo id
Os filhos não herdam as constraints PK e FK
*/
create table documento.arquivo_versao_externo
(
	-----------------------------------------------------------------------------------
	dh_alteracao timestamp with time zone not null,
	id_sessao_alt bigint not null,
	-----------------------------------------------------------------------------------
	id bigint not null,
	vr_armazenado text,
	primary key (id),
	foreign key (id) references documento.arquivo_versao (id),
	foreign key (id_sessao_alt) references comum.sessao (id)
);
--inherits (documento.arquivo_versao);

create index on documento.arquivo_versao_externo (dh_alteracao);
create index on documento.arquivo_versao_externo (id_sessao_alt);

create index on documento.arquivo_versao_externo (vr_armazenado);

--=======================================================================================================================================================

/*
A herança precisa ser excludente: ou um, ou outro. Caso contrario o pai terá dois registros com o mesmo id
Os filhos não herdam as constraints PK e FK
*/
create table documento.arquivo_versao_lob
(
	-----------------------------------------------------------------------------------
	dh_alteracao timestamp with time zone not null,
	id_sessao_alt bigint not null,
	-----------------------------------------------------------------------------------
	id bigint not null,
	vr_armazenado oid,
	primary key (id),
    foreign key (id) references documento.arquivo_versao (id),
	foreign key (id_sessao_alt) references comum.sessao (id)
);
--inherits (documento.arquivo_versao);

create index on documento.arquivo_versao_lob (dh_alteracao);
create index on documento.arquivo_versao_lob (id_sessao_alt);

create index on documento.arquivo_versao_lob (vr_armazenado); --https://www.postgresql.org/docs/current/lo-funcs.html

--=======================================================================================================================================================

/*
A herança precisa ser excludente: ou um, ou outro. Caso contrario o pai terá dois registros com o mesmo id
Os filhos não herdam as constraints PK e FK
*/
create table documento.arquivo_versao_json
(
	-----------------------------------------------------------------------------------
	dh_alteracao timestamp with time zone not null,
	id_sessao_alt bigint not null,
	-----------------------------------------------------------------------------------
	id bigint not null,
	vr_armazenado jsonb,
	primary key (id),
    foreign key (id) references documento.arquivo_versao (id),
	foreign key (id_sessao_alt) references comum.sessao (id)
);
--inherits (documento.arquivo_versao);

create index on documento.arquivo_versao_json (dh_alteracao);
create index on documento.arquivo_versao_json (id_sessao_alt);

create index on documento.arquivo_versao_json using gin (vr_armazenado);

--=======================================================================================================================================================

/*
A herança precisa ser excludente: ou um, ou outro. Caso contrario o pai terá dois registros com o mesmo id
Os filhos não herdam as constraints PK e FK
*/
create table documento.arquivo_versao_xml
(
	-----------------------------------------------------------------------------------
	dh_alteracao timestamp with time zone not null,
	id_sessao_alt bigint not null,
	-----------------------------------------------------------------------------------
	id bigint not null,
	vr_armazenado xml,
	primary key (id),
    foreign key (id) references documento.arquivo_versao (id),
	foreign key (id_sessao_alt) references comum.sessao (id)
);
--inherits (documento.arquivo_versao);

create index on documento.arquivo_versao_xml (dh_alteracao);
create index on documento.arquivo_versao_xml (id_sessao_alt);

--create index on documento.arquivo_versao_xml using gin (vr_armazenado);
--ERROR:  data type xml has no default operator class for access method "gin"
--HINT:  You must specify an operator class for the index or define a default operator class for the data type.
--=======================================================================================================================================================

/*
drop table if exists psi.oferta_curso_fase_arq cascade;
create table psi.oferta_curso_fase_arq
(
	-----------------------------------------------------------------------------------
	dh_alteracao timestamp with time zone not null,
	id_sessao_alt bigint not null,
	-----------------------------------------------------------------------------------
	id bigserial not null,
	id_processo bigint not null,
	id_oferta_curso bigint not null,
	id_modo_ingresso bigint not null,
	id_fase bigint not null,
	id_cronograma bigint not null,
	id_arquivo bigint not null,
	id_arquivo_tipo bigint not null,
	primary key (id),
	foreign key (id_processo, id_oferta_curso, id_modo_ingresso, id_fase) references psi.oferta_curso_fase (id_processo, id, id_modo_ingresso, id_fase),
	foreign key (id_processo, id_cronograma) references psi.processo_cronograma_chamada (id_processo, id),
	foreign key (id_arquivo, id_arquivo_tipo) references documento.arquivo (id, id_arquivo_tipo),
	foreign key (id_sessao_alt) references comum.sessao (id),
	unique (id_processo, id_oferta_curso, id_modo_ingresso, id_fase, id_cronograma, id_arquivo_tipo) -- Aceita um tipo de arquivo para cada oferta_curso
);
*/

