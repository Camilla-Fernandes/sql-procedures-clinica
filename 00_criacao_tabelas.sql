-- ============================================
-- CRIAÇÃO DAS TABELAS (PostgreSQL)
-- ============================================

DROP TABLE IF EXISTS sessoes;
DROP TABLE IF EXISTS pacientes;
DROP TABLE IF EXISTS terapeutas;
DROP TABLE IF EXISTS salas;
DROP TABLE IF EXISTS convenios;

CREATE TABLE convenios (
	id   SERIAL PRIMARY KEY,
	nome VARCHAR(100) NOT NULL
);

CREATE TABLE pacientes (
	id          SERIAL PRIMARY KEY,
	nome        VARCHAR(100) NOT NULL,
	convenio_id INT REFERENCES convenios(id)
);

CREATE TABLE terapeutas (
	id            SERIAL PRIMARY KEY,
	nome          VARCHAR(100) NOT NULL,
	especialidade VARCHAR(100)
);

CREATE TABLE salas (
	id   SERIAL PRIMARY KEY,
	nome VARCHAR(50) NOT NULL
);

CREATE TABLE sessoes (
	id           SERIAL PRIMARY KEY,
	paciente_id  INT NOT NULL REFERENCES pacientes(id),
	terapeuta_id INT NOT NULL REFERENCES terapeutas(id),
	sala_id      INT NOT NULL REFERENCES salas(id),
	data_hora    TIMESTAMP NOT NULL,
	valor        NUMERIC(10,2) NOT NULL,
	status       VARCHAR(20) NOT NULL DEFAULT 'agendada'
				 CHECK (status IN ('agendada', 'realizada', 'cancelada', 'falta'))
);

-- ============================================
-- DADOS DE EXEMPLO
-- ============================================

INSERT INTO convenios (nome) VALUES
	('Unimed'),
	('Amil'),
	('Particular');

INSERT INTO pacientes (nome, convenio_id) VALUES
	('Maria Souza', 1),
	('João Lima', 2),
	('Ana Costa', NULL);

INSERT INTO terapeutas (nome, especialidade) VALUES
	('Dr. Carlos Mendes', 'Psicologia'),
	('Dra. Paula Rocha', 'Fonoaudiologia');

INSERT INTO salas (nome) VALUES
	('Sala 1'),
	('Sala 2');

INSERT INTO sessoes (paciente_id, terapeuta_id, sala_id, data_hora, valor, status) VALUES
	(1, 1, 1, NOW() + INTERVAL '3 days', 200.00, 'agendada'),
	(2, 2, 2, NOW() + INTERVAL '5 days', 120.00, 'agendada'),
	(3, 1, 1, NOW() - INTERVAL '2 days', 150.00, 'realizada');
