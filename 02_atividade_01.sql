CREATE DATABASE db_rh;

USE db_rh;

CREATE TABLE colaborators (
	id BINARY(16) PRIMARY KEY DEFAULT (UUID_TO_BIN(UUID())) ,
    name VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    role VARCHAR(255) NOT NULL,
    salary DECIMAL(6,2) NULL   
);

INSERT INTO colaborators (name, email, role, salary) VALUES (
	"João da Silva", "joao@email.com.br", "Desenvolvedor Júnior", 3450.00
);
INSERT INTO colaborators (name, email, role, salary) VALUES (
	"Pedro Júnior Pereira", "pedro_junior@email.com.br", "Desenvolvedor Senior", 8990.00
);
INSERT INTO colaborators (name, email, role, salary) VALUES (
	"Carlos André Sousa", "carlos_sousa99@email.com", "Analista de Infraestrutura Pleno", 5690.00
);
INSERT INTO colaborators (name, email, role, salary) VALUES (
	"André Carlos Rocha", "andre99@email.com.br", "Gerente de Projetos Pleno", 5390.00
);
INSERT INTO colaborators (name, email, role, salary) VALUES (
	"Maria Andréia Pereira", "maria_andreia@email.com", "Desenvolvedora Senior", 9390.00
);

SELECT BIN_TO_UUID(id) AS id, name, email, role, salary FROM colaborators;

SELECT BIN_TO_UUID(id) AS id, name, email, role, salary FROM colaborators WHERE salary > 2000;

SELECT BIN_TO_UUID(id) AS id, name, email, role, salary FROM colaborators WHERE salary < 2000;

UPDATE colaborators SET name = "João Pedro da Silva", email = "joao_pedro@email.com", role = "Desenvolvedor Pleno", salary = 5850.00 WHERE id = UUID_TO_BIN("6d5b57d1-5078-11f1-935c-cc28aa7a7f3e");











