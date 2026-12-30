--%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
--%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
--%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
--%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

create table orgao.servidor
(
	-----------------------------------------------------------------------------------
	dh_alteracao timestamp with time zone not null,
	id_sessao_alt bigint not null,
	-----------------------------------------------------------------------------------
	id bigint not null,
	primary key (id),
	foreign key (id) references cadunico.pessoa_fisica (id),
	foreign key (id_sessao_alt) references comum.sessao (id)
);

create index on orgao.servidor (dh_alteracao);
create index on orgao.servidor (id_sessao_alt);

-- Estrutura organizacional por unidade do IFRS
-- Cada campus possui sua arvore
-- E um cada filho deve ser da mesma unidade
create table orgao.departamento
(
	-----------------------------------------------------------------------------------
	dh_alteracao timestamp with time zone not null,
	id_sessao_alt bigint not null,
	-----------------------------------------------------------------------------------
	id bigserial not null,
	id_unidade bigint not null,
	nm_departamento character varying not null,
	id_departamento bigint,
	primary key (id, id_unidade),
	foreign key (id_unidade) references permissao.unidade (id),
	foreign key (id_departamento, id_unidade) references orgao.departamento (id, id_unidade),
	foreign key (id_sessao_alt) references comum.sessao (id)
);

create index on orgao.departamento (dh_alteracao);
create index on orgao.departamento (id_sessao_alt);

create index on orgao.departamento (id_unidade);
create index on orgao.departamento (nm_departamento);
create index on orgao.departamento (id_departamento);

create table orgao.matricula_servidor
(
	-----------------------------------------------------------------------------------
	dh_alteracao timestamp with time zone not null,
	id_sessao_alt bigint not null,
	-----------------------------------------------------------------------------------
	id bigserial not null,
	id_servidor bigint not null,
	nr_matricula character varying not null,
	id_unidade_lotacao bigint not null,
	id_unidade_exercicio bigint not null,
	dt_inicio date not null,
	dt_fim date,
	nm_cargo character varying,
	fg_ativo boolean,
	id_matricula_servidor_depto bigint, -- Departamento atual do servidor
	primary key (id, id_unidade_exercicio),
	foreign key (id_servidor) references orgao.servidor (id),
	foreign key (id_unidade_lotacao) references permissao.unidade (id),
	foreign key (id_unidade_exercicio) references permissao.unidade (id),
	foreign key (id_sessao_alt) references comum.sessao (id),
	check
	(
		coalesce(dt_inicio, dt_fim - '1 day'::interval) < coalesce(dt_fim, dt_inicio + '1 day'::interval)
	)
);

create index on orgao.matricula_servidor (dh_alteracao);
create index on orgao.matricula_servidor (id_sessao_alt);

create index on orgao.matricula_servidor (id_servidor);
create index on orgao.matricula_servidor (nr_matricula);
create index on orgao.matricula_servidor (id_unidade_lotacao);
create index on orgao.matricula_servidor (id_unidade_exercicio);
create index on orgao.matricula_servidor (dt_inicio);
create index on orgao.matricula_servidor (dt_fim);
create index on orgao.matricula_servidor (nm_cargo);
create index on orgao.matricula_servidor (fg_ativo);
create index on orgao.matricula_servidor (id_matricula_servidor_depto);

create table orgao.matricula_servidor_depto
(
	-----------------------------------------------------------------------------------
	dh_alteracao timestamp with time zone not null,
	id_sessao_alt bigint not null,
	-----------------------------------------------------------------------------------
	id bigserial not null,
	id_matricula_servidor bigint not null,
	id_unidade_exercicio bigint not null,
	id_departamento bigint,
	dt_inicio date not null,
	dt_fim date,
	primary key (id),
	foreign key (id_matricula_servidor, id_unidade_exercicio) references orgao.matricula_servidor (id, id_unidade_exercicio),
	foreign key (id_departamento, id_unidade_exercicio) references orgao.departamento (id, id_unidade),
	foreign key (id_sessao_alt) references comum.sessao (id),
	check
	(
		coalesce(dt_inicio, dt_fim - '1 day'::interval) < coalesce(dt_fim, dt_inicio + '1 day'::interval)
	)
);

create index on orgao.matricula_servidor_depto (dh_alteracao);
create index on orgao.matricula_servidor_depto (id_sessao_alt);

create index on orgao.matricula_servidor_depto (id_matricula_servidor);
create index on orgao.matricula_servidor_depto (id_unidade_exercicio);
create index on orgao.matricula_servidor_depto (id_departamento);
create index on orgao.matricula_servidor_depto (dt_inicio);
create index on orgao.matricula_servidor_depto (dt_fim);


