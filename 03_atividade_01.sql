CREATE DATABASE db_generation_game_online;

USE db_generation_game_online;

CREATE TABLE tb_classes(
	id BINARY(16) PRIMARY KEY DEFAULT (UUID_TO_BIN(UUID())),
    name VARCHAR(100) UNIQUE NOT NULL,
    bonus VARCHAR(100) NOT NULL    
);

CREATE TABLE tb_personagens(
	id BINARY(16) PRIMARY KEY DEFAULT (UUID_TO_BIN(UUID())),
    name VARCHAR(255) UNIQUE NOT NULL,
    health INT NOT NULL,
    attack INT NOT NULL,
    defense INT NOT NULL,
    class_id BINARY(16) NOT NULL,
    FOREIGN KEY (class_id) REFERENCES tb_classes(id)
);

INSERT INTO tb_classes (name, bonus)VALUES
("Tank", "Possui armadura pesada"),
("Pyromancer", "Possui magias de fogo"),
("Paladin", "Possui habilidades de cura"),
("Knight", "Possui uma espada e um escudo"),
("Assassin", "Possui habilidades furtivas");

INSERT INTO tb_personagens( name, health, attack, defense, class_id) VALUES
("Artorias", 5500, 9000, 3000, UUID_TO_BIN("f558438f-52ec-11f1-935c-cc28aa7a7f3e")),
("Solaire", 6000, 4000, 6000, UUID_TO_BIN("f558432d-52ec-11f1-935c-cc28aa7a7f3e")),
("Havel", 10000, 3500, 9000, UUID_TO_BIN("f5583f20-52ec-11f1-935c-cc28aa7a7f3e")),
("Lautrec", 3000, 10000, 2000, UUID_TO_BIN("f55843e5-52ec-11f1-935c-cc28aa7a7f3e")),
("Queelana", 4000, 9000, 4000, UUID_TO_BIN("f5584274-52ec-11f1-935c-cc28aa7a7f3e")),
("Gwyn", 6000, 9300, 3400, UUID_TO_BIN("f558438f-52ec-11f1-935c-cc28aa7a7f3e")),
("Siegmeyer", 4800, 5000, 7000, UUID_TO_BIN("f558438f-52ec-11f1-935c-cc28aa7a7f3e")),
("Ornstein", 4800, 7000, 4000, UUID_TO_BIN("f558438f-52ec-11f1-935c-cc28aa7a7f3e"));

SELECT BIN_TO_UUID(id) AS id, name, bonus FROM tb_classes;
SELECT
BIN_TO_UUID(p.id) AS id,
p.name,
p.health,
p.attack,
p.defense,
c.name AS class_name,
c.bonus AS class_bonus
FROM tb_personagens p
INNER JOIN tb_classes c ON p.class_id = c.id;

SELECT
BIN_TO_UUID(p.id) AS id,
p.name,
p.health,
p.attack,
p.defense,
c.name AS class_name,
c.bonus AS class_bonus
FROM tb_personagens p
INNER JOIN tb_classes c ON p.class_id = c.id WHERE attack > 2000;

SELECT
BIN_TO_UUID(p.id) AS id,
p.name,
p.health,
p.attack,
p.defense,
c.name AS class_name,
c.bonus AS class_bonus
FROM tb_personagens p
INNER JOIN tb_classes c ON p.class_id = c.id WHERE defense BETWEEN 1000 AND 2000;

SELECT
BIN_TO_UUID(p.id) AS id,
p.name,
p.health,
p.attack,
p.defense,
c.name AS class_name,
c.bonus AS class_bonus
FROM tb_personagens p
INNER JOIN tb_classes c ON p.class_id = c.id WHERE p.name LIKE "%c%";

SELECT
BIN_TO_UUID(p.id) AS id,
p.name,
p.health,
p.attack,
p.defense,
c.name AS class_name,
c.bonus AS class_bonus
FROM tb_personagens p
INNER JOIN tb_classes c ON p.class_id = c.id WHERE c.name = "Knight";






