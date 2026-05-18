CREATE DATABASE db_school;

USE db_school;

CREATE TABLE students (
	id BINARY(16) PRIMARY KEY DEFAULT (UUID_TO_BIN(UUID())) ,
    name VARCHAR(255) NOT NULL,
    date_of_birth DATE NOT NULL,
	class VARCHAR(20) NOT NULL,
    avg_grades DECIMAL(4,1)
);

INSERT INTO students (name, date_of_birth, class, avg_grades) VALUES 
("Pedro Luis Santos", "2009-01-04", "3°C", 7.5), 
("Mariana Oliveira Costa", "2008-05-12", "3°A", 8.7),
("Lucas Henrique Almeida", "2008-09-23", "3°B", 6.9),
("Beatriz Fernandes Lima", "2009-02-17", "3°C", 9.1),
("Gabriel Souza Rocha", "2008-11-30", "3°D", 7.8),
("Ana Clara Martins", "2008-03-08", "3°A", 8.2), 
("Rafael Gomes Pereira", "2009-07-19", "3°B", 7.1),
("Juliana Ribeiro Alves", "2008-12-02", "3°C", 9.4),
("Thiago Mendes Carvalho", "2009-04-27", "3°D", 6.8);

SELECT BIN_TO_UUID(id) as id, name, date_of_birth, class, avg_grades FROM students;

SELECT BIN_TO_UUID(id) as id, name, date_of_birth, class, avg_grades FROM students WHERE avg_grades > 7.0;
SELECT BIN_TO_UUID(id) as id, name, date_of_birth, class, avg_grades FROM students WHERE avg_grades < 7.0;

UPDATE students SET avg_grades = 7.2 WHERE id = UUID_TO_BIN("3e6a9671-52e2-11f1-935c-cc28aa7a7f3e");

