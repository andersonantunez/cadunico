
create table cadunico.pessoa_tipo
(
	-----------------------------------------------------------------------------------
    dh_alteracao timestamp with time zone not null,
	-----------------------------------------------------------------------------------
    id bigserial not null,
    nm_pessoa_tipo character varying not null,
    primary key (id),
	unique (nm_pessoa_tipo)
);

create index on cadunico.pessoa_tipo (dh_alteracao);

create unique index on cadunico.pessoa_tipo (nm_pessoa_tipo);

create table cadunico.pessoa
(
	-----------------------------------------------------------------------------------
    dh_alteracao timestamp with time zone not null,
	-----------------------------------------------------------------------------------
	id bigserial not null,
	id_pessoa_tipo bigint not null,
	nr_cpf_cnpj utl.dm_cpf_cnpj not null,
	nm_pessoa character varying not null,	
	primary key (id),
	foreign key (id_pessoa_tipo) references cadunico.pessoa_tipo (id)
);

create index on cadunico.pessoa (dh_alteracao);

create index on cadunico.pessoa (id_pessoa_tipo);
create unique index on cadunico.pessoa (utl.fc_mantem_somente_numeros(nr_cpf_cnpj));
create index on cadunico.pessoa (nr_cpf_cnpj);
create index on cadunico.pessoa (nm_pessoa);

--%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
--\ir 4-tables_gpa.sql
--%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

-- Essa tabela impede que um usuario consulte algum processo seletivo de um cliente diferente
-- Nesse caso, todos os servidores do IFRS precisam estar nessa tabela
-- Foi comentado porque ainda nao a melhor maneira de pensar sobre permissao
/*
create table gpa.cliente_usuario
(
	-----------------------------------------------------------------------------------
	dh_alteracao timestamp with time zone not null,
	id_sessao_alt bigint not null,
	-----------------------------------------------------------------------------------
	id bigserial not null,
	id_cliente integer not null,
	id_usuario bigint not null,
	primary key (id),
	foreign key (id_cliente) references gpa.cliente (id),
	foreign key (id_usuario) references cadunico.sessao (id),
	unique (id_cliente, id_usuario)
);

create index on gpa.cliente (dh_alteracao);
create index on gpa.cliente (id_sessao_alt);

create index on gpa.cliente_usuario (id);
create index on gpa.cliente_usuario (id_usuario);
create index on gpa.cliente_usuario (id_cliente);
*/

--%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

create table cadunico.raca
(
	-----------------------------------------------------------------------------------
	dh_alteracao timestamp with time zone not null,
	id_sessao_alt bigint not null,
	-----------------------------------------------------------------------------------
	id bigserial not null,
	nm_raca character varying not null,
	primary key (id),
	foreign key (id_sessao_alt) references comum.sessao (id),
	unique (nm_raca)
);

create index on cadunico.raca (dh_alteracao);
create index on cadunico.raca (id_sessao_alt);

create table cadunico.genero
(
	-----------------------------------------------------------------------------------
	dh_alteracao timestamp with time zone not null,
	id_sessao_alt bigint not null,
	-----------------------------------------------------------------------------------
	id bigserial not null,
	nm_genero character varying not null,
	primary key (id),
	foreign key (id_sessao_alt) references comum.sessao (id),
	unique (nm_genero)
);

create index on cadunico.genero (dh_alteracao);
create index on cadunico.genero (id_sessao_alt);


create table cadunico.identidade_genero
(
	-----------------------------------------------------------------------------------
	dh_alteracao timestamp with time zone not null,
	id_sessao_alt bigint not null,
	-----------------------------------------------------------------------------------
	id bigserial not null,
	nm_identidade_genero character varying not null,
	primary key (id),
	foreign key (id_sessao_alt) references comum.sessao (id),
	unique (nm_identidade_genero)
);

create index on cadunico.identidade_genero (dh_alteracao);
create index on cadunico.identidade_genero (id_sessao_alt);

create table cadunico.estado_civil
(
	-----------------------------------------------------------------------------------
	dh_alteracao timestamp with time zone not null,
	id_sessao_alt bigint not null,
	-----------------------------------------------------------------------------------
	id bigserial not null,
	nm_estado_civil character varying not null,
	primary key (id),
	unique (nm_estado_civil)
);

create index on cadunico.estado_civil (dh_alteracao);
create index on cadunico.estado_civil (id_sessao_alt);

create table cadunico.pais
(
	-----------------------------------------------------------------------------------
	dh_alteracao timestamp with time zone not null,
	id_sessao_alt bigint not null,
	-----------------------------------------------------------------------------------
    id bigserial not null,
    nm_pais character varying (50) not null,
    cd_iso character varying,
    cd_m49 bigint,
	vr_coord_geo point,
	cd_sigaa bigint,
	primary key (id),
	foreign key (id_sessao_alt) references comum.sessao (id),
	unique (cd_m49)
);

create index on cadunico.pais (dh_alteracao);
create index on cadunico.pais (id_sessao_alt);

create table cadunico.estado
(
	-----------------------------------------------------------------------------------
	dh_alteracao timestamp with time zone not null,
	id_sessao_alt bigint not null,
	-----------------------------------------------------------------------------------
    id bigserial not null,
    nm_estado character varying not null,
    cd_estado character varying not null,
    cd_ibge utl.dm_ibge_estado not null,
    id_pais bigint not null,
	vr_coord_geo point,
    primary key (id),
	-----------------------------------------------------------------
    foreign key (id_pais) references cadunico.pais (id),
	foreign key (id_sessao_alt) references comum.sessao (id),
	-----------------------------------------------------------------
	unique (cd_ibge)
);

create index on cadunico.estado (dh_alteracao);
create index on cadunico.estado (id_sessao_alt);
create index on cadunico.estado (id_pais);

create table cadunico.cidade
(
	-----------------------------------------------------------------------------------
	dh_alteracao timestamp with time zone not null,
	id_sessao_alt bigint not null,
	-----------------------------------------------------------------------------------
    id bigserial not null,
    nm_cidade character varying not null,
    cd_ibge utl.dm_ibge_cidade not null,
    id_estado bigint not null,
	vr_coord_geo point,
	cd_sigaa bigint,
    primary key (id),
	-----------------------------------------------------------------
    foreign key (id_estado) references cadunico.estado (id),
	foreign key (id_sessao_alt) references comum.sessao (id),
	-----------------------------------------------------------------
	unique (cd_ibge)
);

create index on cadunico.cidade (dh_alteracao);
create index on cadunico.cidade (id_sessao_alt);
create index on cadunico.cidade (id_estado);

--https://www.regular-expressions.info/posixbrackets.html
--http://braziljs.github.io/eloquente-javascript/chapters/expressoes-regulares/
--create index on cadunico.cidade (regexp_replace(utl.fc_retira_acentos(upper(nullif(nm_cidade, ''))), '[^[:alpha:]]', '', 'g'));

create table cadunico.lateralidade
(
	-----------------------------------------------------------------------------------
	dh_alteracao timestamp with time zone not null,
	id_sessao_alt bigint not null,
	-----------------------------------------------------------------------------------
    id bigserial not null,
    nm_lateralidade character varying not null,
    primary key (id),
	foreign key (id_sessao_alt) references comum.sessao (id)
);

create index on cadunico.lateralidade (dh_alteracao);
create index on cadunico.lateralidade (id_sessao_alt);

create table cadunico.tipo_sanguineo
(
	-----------------------------------------------------------------------------------
	dh_alteracao timestamp with time zone not null,
	id_sessao_alt bigint not null,
	-----------------------------------------------------------------------------------
    id bigserial not null,
    nm_tipo_sanguineo character varying not null,
    cd_fator_rh utl.dm_fator_rh, -- Existem casos raros de RH Nulo
    primary key (id),
	-----------------------------------------------------------------
	foreign key (id_sessao_alt) references comum.sessao (id),
    unique (nm_tipo_sanguineo, cd_fator_rh)	
);

create index on cadunico.tipo_sanguineo (dh_alteracao);
create index on cadunico.tipo_sanguineo (id_sessao_alt);

create table cadunico.pessoa_fisica
(
	-----------------------------------------------------------------------------------
	dh_alteracao timestamp with time zone not null,
	id_sessao_alt bigint not null,
	-----------------------------------------------------------------------------------
	id bigint not null, --@@@@@@@ heranca
	dt_nascimento date,
	id_raca bigint,
	id_genero bigint,
	id_estado_civil bigint,
	id_nacionalidade bigint,
	id_naturalidade bigint,
	id_lateralidade bigint,
	id_tipo_sanguineo bigint,
	primary key (id),
	foreign key (id) references cadunico.pessoa_fisica (id) on delete cascade,
	foreign key (id_raca) references cadunico.raca (id),
	foreign key (id_genero) references cadunico.genero (id),
	foreign key (id_estado_civil) references cadunico.estado_civil (id),
	foreign key (id_nacionalidade) references cadunico.pais (id),
	foreign key (id_naturalidade) references cadunico.cidade (id),
	foreign key (id_lateralidade) references cadunico.lateralidade (id),
	foreign key (id_tipo_sanguineo) references cadunico.tipo_sanguineo (id),
	foreign key (id_sessao_alt) references comum.sessao (id)	
);

create index on cadunico.pessoa_fisica (dh_alteracao);
create index on cadunico.pessoa_fisica (id_sessao_alt);

create index on cadunico.pessoa_fisica (dt_nascimento);
create index on cadunico.pessoa_fisica (id_raca);
create index on cadunico.pessoa_fisica (id_genero);
create index on cadunico.pessoa_fisica (id_estado_civil);
create index on cadunico.pessoa_fisica (id_nacionalidade);
create index on cadunico.pessoa_fisica (id_naturalidade);
create index on cadunico.pessoa_fisica (id_lateralidade);
create index on cadunico.pessoa_fisica (id_tipo_sanguineo);

--create unique index on cadunico.pessoa_fisica (utl.fc_mantem_somente_numeros(nr_cpf)); --########
--create index on cadunico.pessoa_fisica (nr_cpf); -- Importante pois estava deixando as consultas muito lentas

create table cadunico.pessoa_juridica
(
	-----------------------------------------------------------------------------------
	dh_alteracao timestamp with time zone not null,
	id_sessao_alt bigint not null,
	-----------------------------------------------------------------------------------
	id bigint not null, --@@@@@@@ heranca
	dt_abertura date,
	nm_logo character varying,
	primary key (id), -- constraints do pai pois nao são herdadas
	foreign key (id) references cadunico.pessoa (id) on delete cascade, -- constraints do pai pois nao são herdadas
	foreign key (id_sessao_alt) references comum.sessao (id)
);

create index on cadunico.pessoa_juridica (dh_alteracao);
create index on cadunico.pessoa_juridica (id_sessao_alt);

--create unique index on cadunico.pessoa_juridica (utl.fc_mantem_somente_numeros(nr_cnpj)); --########

--#####################################################################################
-- Essa tabela identifica as pessoas fisicas responsaveis por um pessoa juridica
-- Resolvi comentar essa tabela porque nao sei se ela terá utilidade
--create table cadunico.pessoa_juridica_fisica
--(
--	-----------------------------------------------------------------------------------
--	dh_alteracao timestamp with time zone not null,
--	id_sessao_alt bigint not null,
--	-----------------------------------------------------------------------------------
--	id bigserial not null,
--	id_pessoa_juridica bigint not null,
--	id_pessoa_fisica bigint not null,
--	primary key (id),
--	foreign key (id_pessoa_juridica) references cadunico.pessoa_juridica (id),
--	foreign key (id_pessoa_fisica) references cadunico.pessoa_fisica (id),
--	foreign key (id_sessao_alt) references comum.sessao (id),
--	unique (id_pessoa_juridica, id_pessoa_fisica)
--);
--
--create index on cadunico.pessoa_juridica_fisica (dh_alteracao);
--create index on cadunico.pessoa_juridica_fisica (id_sessao_alt);
--#####################################################################################

--%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% FONE CELULAR E EMAIL

create table cadunico.fone_tipo
(	
	-----------------------------------------------------------------------------------
	dh_alteracao timestamp with time zone not null,
	id_sessao_alt bigint not null,
	-----------------------------------------------------------------------------------
	id bigint not null,
	nm_fone_tipo character varying not null,
	primary key (id),
	foreign key (id_sessao_alt) references comum.sessao (id),
	unique (nm_fone_tipo)
);

create index on cadunico.fone_tipo (dh_alteracao);
create index on cadunico.fone_tipo (id_sessao_alt);

create table cadunico.pessoa_fone_celular
(
	-----------------------------------------------------------------------------------
	dh_alteracao timestamp with time zone not null,
	id_sessao_alt bigint not null,
	-----------------------------------------------------------------------------------
	id bigserial not null,
	id_pessoa bigint not null,
	id_fone_tipo bigint not null,
	nr_ddd_celular utl.dm_fone_ddd not null,
	nr_fone_celular utl.dm_fone_celular not null,
	primary key (id),
	foreign key (id_pessoa) references cadunico.pessoa (id) on delete cascade,
	foreign key (id_fone_tipo) references cadunico.fone_tipo (id),
	foreign key (id_sessao_alt) references comum.sessao (id),
	unique (id_pessoa, id_fone_tipo)
);

create index on cadunico.pessoa_fone_celular (dh_alteracao);
create index on cadunico.pessoa_fone_celular (id_sessao_alt);

create index on cadunico.pessoa_fone_celular (id_pessoa);
create index on cadunico.pessoa_fone_celular (id_fone_tipo);


create table cadunico.pessoa_fone_fixo
(
	-----------------------------------------------------------------------------------
	dh_alteracao timestamp with time zone not null,
	id_sessao_alt bigint not null,
	-----------------------------------------------------------------------------------
	id bigserial not null,
	id_pessoa bigint not null,
	id_fone_tipo bigint not null,
	nr_ddd_fixo utl.dm_fone_ddd not null,
	nr_fone_fixo utl.dm_fone_fixo not null,
	primary key (id),
	foreign key (id_pessoa) references cadunico.pessoa (id) on delete cascade,
	foreign key (id_fone_tipo) references cadunico.fone_tipo (id),
	foreign key (id_sessao_alt) references comum.sessao (id),
	unique (id_pessoa, id_fone_tipo)
);

create index on cadunico.pessoa_fone_fixo (dh_alteracao);
create index on cadunico.pessoa_fone_fixo (id_sessao_alt);

create index on cadunico.pessoa_fone_fixo (id_pessoa);
create index on cadunico.pessoa_fone_fixo (id_fone_tipo);

--%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% EMAIL

create table cadunico.email_tipo
(
	-----------------------------------------------------------------------------------
	dh_alteracao timestamp with time zone not null,
	id_sessao_alt bigint not null,
	-----------------------------------------------------------------------------------
	id bigint not null,
	nm_email_tipo character varying not null,
	primary key (id),
	foreign key (id_sessao_alt) references comum.sessao (id),
	unique (nm_email_tipo)
);

create index on cadunico.email_tipo (dh_alteracao);
create index on cadunico.email_tipo (id_sessao_alt);

create table cadunico.pessoa_email
(
	-----------------------------------------------------------------------------------
	dh_alteracao timestamp with time zone not null,
	id_sessao_alt bigint not null,
	-----------------------------------------------------------------------------------
	id bigserial not null,
	id_pessoa bigint not null,
	id_email_tipo bigint not null,
	ed_email utl.dm_email not null,
	primary key (id),
	foreign key (id_pessoa) references cadunico.pessoa (id) on delete cascade,
	foreign key (id_email_tipo) references cadunico.email_tipo (id),
	foreign key (id_sessao_alt) references comum.sessao (id),
	unique (id_pessoa, id_email_tipo)
);

create index on cadunico.pessoa_email (dh_alteracao);
create index on cadunico.pessoa_email (id_sessao_alt);

create index on cadunico.pessoa_email (id_pessoa);
create index on cadunico.pessoa_email (id_email_tipo);

--%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

create table cadunico.pessoa_social
(
	-----------------------------------------------------------------------------------
	dh_alteracao timestamp with time zone not null,
	id_sessao_alt bigint not null,
	-----------------------------------------------------------------------------------
	id bigint not null, --@@@@@@@ heranca
    nm_social character varying,
    primary key (id),
	foreign key (id) references cadunico.pessoa_fisica (id) on delete cascade,
	foreign key (id_sessao_alt) references comum.sessao (id)
);

create index on cadunico.pessoa_social (dh_alteracao);
create index on cadunico.pessoa_social (id_sessao_alt);

-- Optou-se por nao incluir os pais como referencia de outro registro de pessoa fisica
-- pois muitos legados nao possuem o CPFs dos pais 
create table cadunico.pessoa_filiacao
(
	-----------------------------------------------------------------------------------
	dh_alteracao timestamp with time zone not null,
	id_sessao_alt bigint not null,
	-----------------------------------------------------------------------------------
	id bigint not null, --@@@@@@@ heranca
    nr_cpf_pai utl.dm_cpf,
    nm_pai character varying,
	nr_ddd_celular_pai utl.dm_fone_ddd,
	nr_fone_celular_pai utl.dm_fone_celular,
    nr_cpf_mae utl.dm_cpf,
    nm_mae character varying,
	nr_ddd_celular_mae utl.dm_fone_ddd,
	nr_fone_celular_mae utl.dm_fone_celular,
	primary key (id),
	foreign key (id) references cadunico.pessoa_fisica (id) on delete cascade,
	foreign key (id_sessao_alt) references comum.sessao (id)
);

create index on cadunico.pessoa_filiacao (dh_alteracao);
create index on cadunico.pessoa_filiacao (id_sessao_alt);

create table cadunico.parentesco
(
	-----------------------------------------------------------------------------------
	dh_alteracao timestamp with time zone not null,
	id_sessao_alt bigint not null,
	-----------------------------------------------------------------------------------
	id bigserial not null,
	nm_parentesco character varying not null,
	primary key (id),
	foreign key (id_sessao_alt) references comum.sessao (id),
	unique (nm_parentesco)
);

create index on cadunico.parentesco (dh_alteracao);
create index on cadunico.parentesco (id_sessao_alt);

-- Mesma coisa aqui: muitos legados nao possuem o cpf do responsavel
create table cadunico.pessoa_responsavel
(
	-----------------------------------------------------------------------------------
	dh_alteracao timestamp with time zone not null,
	id_sessao_alt bigint not null,
	-----------------------------------------------------------------------------------
	id bigint not null, --@@@@@@@ heranca
	nr_cpf_responsavel utl.dm_cpf not null,
	nm_responsavel character varying not null,
	id_parentesco bigint not null,
	nr_fone_celular utl.dm_fone_celular,
	ed_email utl.dm_email,
	primary key (id),
	foreign key (id_parentesco) references cadunico.parentesco (id) on delete cascade,
	foreign key (id_sessao_alt) references comum.sessao (id),
	unique (id, nr_cpf_responsavel)
);

create index on cadunico.pessoa_responsavel (dh_alteracao);
create index on cadunico.pessoa_responsavel (id_sessao_alt);

create index on cadunico.pessoa_responsavel (id_parentesco);

create table cadunico.pessoa_indigena
(
	-----------------------------------------------------------------------------------
	dh_alteracao timestamp with time zone not null,
	id_sessao_alt bigint not null,
	-----------------------------------------------------------------------------------
	id bigint not null, --@@@@@@@ heranca
    nm_povo_indigena character varying,
    nm_terra_indigena character varying,
    primary key (id),
	foreign key (id) references cadunico.pessoa_fisica (id) on delete cascade,
	foreign key (id_sessao_alt) references comum.sessao (id)
);

create index on cadunico.pessoa_indigena (dh_alteracao);
create index on cadunico.pessoa_indigena (id_sessao_alt);

create table cadunico.pessoa_ctps
(
	-----------------------------------------------------------------------------------
	dh_alteracao timestamp with time zone not null,
	id_sessao_alt bigint not null,
	-----------------------------------------------------------------------------------
    id bigint not null, --@@@@@@@ heranca
    nr_nit_pis character varying not null,
    nr_ctps character varying,
	nr_serie character varying,
	id_estado bigint,
    primary key (id),
	foreign key (id) references cadunico.pessoa_fisica (id) on delete cascade,
	foreign key (id_estado) references cadunico.estado (id),
	foreign key (id_sessao_alt) references comum.sessao (id)
);

create index on cadunico.pessoa_ctps (dh_alteracao);
create index on cadunico.pessoa_ctps (id_sessao_alt);

create index on cadunico.pessoa_ctps (nr_nit_pis);
create index on cadunico.pessoa_ctps (nr_ctps);
create index on cadunico.pessoa_ctps (id_estado);

create table cadunico.pessoa_passaporte
(
	-----------------------------------------------------------------------------------
	dh_alteracao timestamp with time zone not null,
	id_sessao_alt bigint not null,
	-----------------------------------------------------------------------------------
    id bigint not null, --@@@@@@@ heranca
    nr_passaporte character varying not null,
    primary key (id),
	foreign key (id) references cadunico.pessoa_fisica (id) on delete cascade,
	foreign key (id_sessao_alt) references comum.sessao (id)
);

create index on cadunico.pessoa_passaporte (dh_alteracao);
create index on cadunico.pessoa_passaporte (id_sessao_alt);

create index on cadunico.pessoa_passaporte (nr_passaporte);

create table cadunico.pessoa_rne
(
	-----------------------------------------------------------------------------------
	dh_alteracao timestamp with time zone not null,
	id_sessao_alt bigint not null,
	-----------------------------------------------------------------------------------
    id bigint not null, --@@@@@@@ heranca
    nr_rne character varying,
	nm_naturalidade character varying,
    primary key (id),
	foreign key (id) references cadunico.pessoa_fisica (id) on delete cascade,
	foreign key (id_sessao_alt) references comum.sessao (id)
);

create index on cadunico.pessoa_rne (dh_alteracao);
create index on cadunico.pessoa_rne (id_sessao_alt);

create index on cadunico.pessoa_rne (nr_rne);

create table cadunico.pessoa_reservista
(
	-----------------------------------------------------------------------------------
	dh_alteracao timestamp with time zone not null,
	id_sessao_alt bigint not null,
	-----------------------------------------------------------------------------------
    id bigint not null, --@@@@@@@ heranca
    nr_reservista character varying not null,
    nr_serie character varying,
    nm_categoria character varying,
    nm_orgao_emissor character varying,
    dt_emissao date,
	id_estado bigint,
    primary key (id),
	foreign key (id) references cadunico.pessoa_fisica (id) on delete cascade,
	foreign key (id_estado) references cadunico.estado(id),
	foreign key (id_sessao_alt) references comum.sessao (id)
);

create index on cadunico.pessoa_reservista (dh_alteracao);
create index on cadunico.pessoa_reservista (id_sessao_alt);

create index on cadunico.pessoa_reservista (nr_reservista);
create index on cadunico.pessoa_reservista (id_estado);

create table cadunico.pessoa_cnh
(
	-----------------------------------------------------------------------------------
	dh_alteracao timestamp with time zone not null,
	id_sessao_alt bigint not null,
	-----------------------------------------------------------------------------------
    id bigint not null, --@@@@@@@ heranca
    nr_cnh character varying not null,
    nm_categoria character varying,
    dt_validade date,
    dt_1habilitacao date,
    id_estado bigint,
    primary key (id),
    foreign key (id) references cadunico.pessoa_fisica (id) on delete cascade,
    foreign key (id_estado) references cadunico.estado (id),
	foreign key (id_sessao_alt) references comum.sessao (id)
);

create index on cadunico.pessoa_cnh (dh_alteracao);
create index on cadunico.pessoa_cnh (id_sessao_alt);

create index on cadunico.pessoa_cnh (nr_cnh);
create index on cadunico.pessoa_cnh (id_estado);

create table cadunico.pessoa_rg
(
	-----------------------------------------------------------------------------------
	dh_alteracao timestamp with time zone not null,
	id_sessao_alt bigint not null,
	-----------------------------------------------------------------------------------
    id bigint not null, --@@@@@@@ heranca
    nr_rg character varying not null,
    nm_orgao_emissor character varying,
    dt_emissao date,
    id_estado bigint,
    primary key (id),
	foreign key (id) references cadunico.pessoa_fisica (id) on delete cascade,
    foreign key (id_estado) references cadunico.estado (id),
	foreign key (id_sessao_alt) references comum.sessao (id)
);

create index on cadunico.pessoa_rg (dh_alteracao);
create index on cadunico.pessoa_rg (id_sessao_alt);

create index on cadunico.pessoa_rg (nr_rg);
create index on cadunico.pessoa_rg (id_estado);

create table cadunico.pessoa_te
(
	-----------------------------------------------------------------------------------
	dh_alteracao timestamp with time zone not null,
	id_sessao_alt bigint not null,
	-----------------------------------------------------------------------------------
    id bigint not null, --@@@@@@@ heranca
    nr_te character varying not null,
    cd_zona character varying,
    nr_secao character varying,
    dt_emissao date,
    id_estado bigint,
    primary key (id),
	foreign key (id) references cadunico.pessoa_fisica (id) on delete cascade,
    foreign key (id_estado) references cadunico.estado (id),
	foreign key (id_sessao_alt) references comum.sessao (id)
);

create index on cadunico.pessoa_te (dh_alteracao);
create index on cadunico.pessoa_te (id_sessao_alt);

create index on cadunico.pessoa_te (nr_te);
create index on cadunico.pessoa_te (id_estado);

create table cadunico.endereco_tipo
(
	-----------------------------------------------------------------------------------
	dh_alteracao timestamp with time zone not null,
	id_sessao_alt bigint not null,
	-----------------------------------------------------------------------------------
	id bigserial not null,
	nm_endereco_tipo character varying not null,
	primary key (id),
	foreign key (id_sessao_alt) references comum.sessao (id)
);

create index on cadunico.endereco_tipo (dh_alteracao);
create index on cadunico.endereco_tipo (id_sessao_alt);

create table cadunico.endereco_zona
(
	-----------------------------------------------------------------------------------
	dh_alteracao timestamp with time zone not null,
	id_sessao_alt bigint not null,
	-----------------------------------------------------------------------------------
	id bigserial not null,
	nm_endereco_zona character varying not null,
	primary key (id),
	foreign key (id_sessao_alt) references comum.sessao (id)
);

create index on cadunico.endereco_zona (dh_alteracao);
create index on cadunico.endereco_zona (id_sessao_alt);

create table cadunico.pessoa_endereco
(
	-----------------------------------------------------------------------------------
	dh_alteracao timestamp with time zone not null,
	id_sessao_alt bigint not null,
	-----------------------------------------------------------------------------------
	id bigserial not null,
	id_pessoa bigint not null,
	id_endereco_tipo bigint not null,
	id_endereco_zona bigint not null,
	nr_cep utl.dm_cep,
	ds_logradouro character varying,
	nr_residencia character varying,
	ds_complemento character varying,
	nm_bairro character varying,
	id_cidade bigint,
	vr_coord_geo point,
	primary key (id),
	foreign key (id_pessoa) references cadunico.pessoa (id) on delete cascade,
	foreign key (id_endereco_tipo) references cadunico.endereco_tipo (id),
	foreign key (id_endereco_zona) references cadunico.endereco_zona (id),
	foreign key (id_cidade) references cadunico.cidade (id),
	foreign key (id_sessao_alt) references comum.sessao (id),
	unique (id_pessoa, id_endereco_tipo)
);

create index on cadunico.pessoa_endereco (dh_alteracao);
create index on cadunico.pessoa_endereco (id_sessao_alt);

create index on cadunico.pessoa_endereco (id_pessoa);
create index on cadunico.pessoa_endereco (id_endereco_tipo);
create index on cadunico.pessoa_endereco (id_endereco_zona);
create index on cadunico.pessoa_endereco (nr_cep);
create index on cadunico.pessoa_endereco (id_cidade);

create table cadunico.formacao_educacional
(
	-----------------------------------------------------------------------------------
	dh_alteracao timestamp with time zone not null,
	id_sessao_alt bigint not null,
	-----------------------------------------------------------------------------------
	id bigserial not null,
    nm_formacao_educacional character varying not null,
    primary key (id),
	foreign key (id_sessao_alt) references comum.sessao (id)
);

create index on cadunico.formacao_educacional (dh_alteracao);
create index on cadunico.formacao_educacional (id_sessao_alt);

create table cadunico.escola_tipo
(
	-----------------------------------------------------------------------------------
	dh_alteracao timestamp with time zone not null,
	id_sessao_alt bigint not null,
	-----------------------------------------------------------------------------------
	id bigserial not null,
    nm_escola_tipo character varying not null,
    primary key (id),
	foreign key (id_sessao_alt) references comum.sessao (id)
);

create index on cadunico.escola_tipo (dh_alteracao);
create index on cadunico.escola_tipo (id_sessao_alt);

create table cadunico.modalidade_ensino
(
	-----------------------------------------------------------------------------------
	dh_alteracao timestamp with time zone not null,
	id_sessao_alt bigint not null,
	-----------------------------------------------------------------------------------
	id bigserial not null,
    nm_modalidade_ensino character varying not null,
    primary key (id),
	foreign key (id_sessao_alt) references comum.sessao (id)
);

create index on cadunico.modalidade_ensino (dh_alteracao);
create index on cadunico.modalidade_ensino (id_sessao_alt);

create table cadunico.pessoa_formacao_educacional
(
	-----------------------------------------------------------------------------------
	dh_alteracao timestamp with time zone not null,
	id_sessao_alt bigint not null,
	-----------------------------------------------------------------------------------
	id bigserial not null,
	id_pessoa bigint not null,
	id_formacao_educacional bigint not null,
	------------------------------------------
	id_escola_tipo bigint,
	nm_escola character varying,
	dt_inicio date,
	dt_fim date,
	id_modalidade_ensino bigint,
	------------------------------------------
	primary key (id),
	foreign key (id_pessoa) references cadunico.pessoa_fisica (id) on delete cascade,
	foreign key (id_formacao_educacional) references cadunico.formacao_educacional (id),
	foreign key (id_escola_tipo) references cadunico.escola_tipo (id),
	foreign key (id_modalidade_ensino) references cadunico.modalidade_ensino (id),
	foreign key (id_sessao_alt) references comum.sessao (id)
);

create index on cadunico.pessoa_formacao_educacional (dh_alteracao);
create index on cadunico.pessoa_formacao_educacional (id_sessao_alt);

create index on cadunico.pessoa_formacao_educacional (id_pessoa);
create index on cadunico.pessoa_formacao_educacional (id_formacao_educacional);
create index on cadunico.pessoa_formacao_educacional (id_escola_tipo);
create index on cadunico.pessoa_formacao_educacional (id_modalidade_ensino);

create table cadunico.pessoa_socioeconomico
(
	-----------------------------------------------------------------------------------
	dh_alteracao timestamp with time zone not null,
	id_sessao_alt bigint not null,
	-----------------------------------------------------------------------------------
	id bigserial not null,
	id_pessoa bigint not null,
	nr_ano_referencia bigint not null,
	vr_renda_familiar numeric,
	qt_membros_familia bigint,
	primary key (id),
	foreign key (id_pessoa) references cadunico.pessoa_fisica (id) on delete cascade,
	foreign key (id_sessao_alt) references comum.sessao (id),
	unique (id_pessoa, nr_ano_referencia)
);

create index on cadunico.pessoa_socioeconomico (dh_alteracao);
create index on cadunico.pessoa_socioeconomico (id_sessao_alt);

create index on cadunico.pessoa_socioeconomico (id_pessoa);
create index on cadunico.pessoa_socioeconomico (nr_ano_referencia);

create table cadunico.programa_social
(
	-----------------------------------------------------------------------------------
	dh_alteracao timestamp with time zone not null,
	id_sessao_alt bigint not null,
	-----------------------------------------------------------------------------------
	id bigserial not null,
    programa_social character varying not null,
    primary key (id),
	foreign key (id_sessao_alt) references comum.sessao (id)
);

create index on cadunico.programa_social (dh_alteracao);
create index on cadunico.programa_social (id_sessao_alt);

create table cadunico.pessoa_socioeconomico_programa
(
	-----------------------------------------------------------------------------------
	dh_alteracao timestamp with time zone not null,
	id_sessao_alt bigint not null,
	-----------------------------------------------------------------------------------
	id bigserial not null,
	id_pessoa_socioeconomico bigint not null,
	id_programa_social bigint not null,
	primary key (id),
	foreign key (id_pessoa_socioeconomico) references cadunico.pessoa_socioeconomico (id),
	foreign key (id_programa_social) references cadunico.programa_social (id),
	foreign key (id_sessao_alt) references comum.sessao (id),
	unique (id_pessoa_socioeconomico, id_programa_social)
);

create index on cadunico.pessoa_socioeconomico_programa (dh_alteracao);
create index on cadunico.pessoa_socioeconomico_programa (id_sessao_alt);

create index on cadunico.pessoa_socioeconomico_programa (id_pessoa_socioeconomico);
create index on cadunico.pessoa_socioeconomico_programa (id_programa_social);

create table cadunico.condicao_especial
(
	-----------------------------------------------------------------------------------
	dh_alteracao timestamp with time zone not null,
	id_sessao_alt bigint not null,
	-----------------------------------------------------------------------------------
	id bigserial not null,
    nm_condicao_especial character varying not null,
	primary key (id),
	foreign key (id_sessao_alt) references comum.sessao (id)
);

create index on cadunico.condicao_especial (dh_alteracao);
create index on cadunico.condicao_especial (id_sessao_alt);

create table cadunico.pessoa_condicao_especial 
(
	-----------------------------------------------------------------------------------
	dh_alteracao timestamp with time zone not null,
	id_sessao_alt bigint not null,
	-----------------------------------------------------------------------------------
	id bigserial not null,
	id_pessoa bigint not null,
	id_condicao_especial bigint not null,
	primary key (id),
	foreign key (id_pessoa) references cadunico.pessoa_fisica (id) on delete cascade,
	foreign key (id_condicao_especial) references cadunico.condicao_especial (id),
	foreign key (id_sessao_alt) references comum.sessao (id),
	unique (id_pessoa, id_condicao_especial)
);

create index on cadunico.pessoa_condicao_especial (dh_alteracao);
create index on cadunico.pessoa_condicao_especial (id_sessao_alt);

create index on cadunico.pessoa_condicao_especial (id_pessoa);
create index on cadunico.pessoa_condicao_especial (id_condicao_especial);

create table cadunico.atendimento_especial
(
	-----------------------------------------------------------------------------------
	dh_alteracao timestamp with time zone not null,
	id_sessao_alt bigint not null,
	-----------------------------------------------------------------------------------
	id bigserial not null,
    nm_atendimento_especial character varying not null,
	fg_exige_atestado boolean,
    primary key (id),
	foreign key (id_sessao_alt) references comum.sessao (id)
);

create index on cadunico.atendimento_especial (dh_alteracao);
create index on cadunico.atendimento_especial (id_sessao_alt);


create table cadunico.condicao_atendimento_especial
(
	-----------------------------------------------------------------------------------
	dh_alteracao timestamp with time zone not null,
	id_sessao_alt bigint not null,
	-----------------------------------------------------------------------------------
	id bigserial not null,
	id_condicao_especial bigint not null,
	id_atendimento_especial bigint not null,
	primary key (id),
	foreign key (id_condicao_especial) references cadunico.condicao_especial (id),
	foreign key (id_atendimento_especial) references cadunico.atendimento_especial (id),
	foreign key (id_sessao_alt) references comum.sessao (id),
	unique (id_condicao_especial, id_atendimento_especial)
);

create index on cadunico.condicao_atendimento_especial (dh_alteracao);
create index on cadunico.condicao_atendimento_especial (id_sessao_alt);

create index on cadunico.condicao_atendimento_especial (id_condicao_especial);
create index on cadunico.condicao_atendimento_especial (id_atendimento_especial);


create table cadunico.pessoa_atendimento_especial 
(
	-----------------------------------------------------------------------------------
	dh_alteracao timestamp with time zone not null,
	id_sessao_alt bigint not null,
	-----------------------------------------------------------------------------------
	id bigserial not null,
	id_pessoa bigint not null,
	id_atendimento_especial bigint not null,
	primary key (id),
	foreign key (id_pessoa) references cadunico.pessoa_fisica (id) on delete cascade,
	foreign key (id_atendimento_especial) references cadunico.atendimento_especial (id),
	foreign key (id_sessao_alt) references comum.sessao (id),
	unique (id_pessoa, id_atendimento_especial)
);

create index on cadunico.pessoa_atendimento_especial (dh_alteracao);
create index on cadunico.pessoa_atendimento_especial (id_sessao_alt);

create index on cadunico.pessoa_atendimento_especial (id_pessoa);
create index on cadunico.pessoa_atendimento_especial (id_atendimento_especial);


create table cadunico.pessoa_arquivo
(
	-----------------------------------------------------------------------------------
	dh_alteracao timestamp with time zone not null,
	id_sessao_alt bigint not null,
	-----------------------------------------------------------------------------------
	id bigserial not null,
	id_pessoa bigint not null,
	id_arquivo bigint not null,
	id_arquivo_tipo bigint not null,
	primary key (id),
	foreign key (id_pessoa) references cadunico.pessoa (id),
	foreign key (id_arquivo, id_arquivo_tipo) references documento.arquivo (id, id_arquivo_tipo),
	foreign key (id_sessao_alt) references comum.sessao (id),
	unique (id_pessoa, id_arquivo_tipo) -- Aceita um tipo de arquivo por pessoa
);


