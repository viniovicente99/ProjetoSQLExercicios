CREATE DATABASE db_farmacia_bem_estar;

USE db_farmacia_bem_estar;

CREATE TABLE tb_categorias(
	id BINARY(16) PRIMARY KEY DEFAULT (UUID_TO_BIN(UUID())),
    name VARCHAR(100) UNIQUE NOT NULL,
    description VARCHAR(250) NOT NULL    
);

CREATE TABLE tb_produtos(
	id BINARY(16) PRIMARY KEY DEFAULT (UUID_TO_BIN(UUID())),
    name VARCHAR(255) UNIQUE NOT NULL,
    brand VARCHAR(50) NOT NULL,
    price DECIMAL(6,2) NOT NULL,
    stock INT NOT NULL,
    category_id BINARY(16) NOT NULL,
    FOREIGN KEY (category_id) REFERENCES tb_categorias(id)
);

INSERT INTO tb_categorias(name, description) VALUES
(
    "Medicamentos",
    "Produtos destinados ao tratamento, prevenção e alívio de doenças e sintomas."
),
(
    "Higiene Pessoal",
    "Produtos voltados para limpeza, cuidados pessoais e bem-estar diário."
),
(
    "Cosméticos",
    "Produtos de beleza e cuidados estéticos para pele, cabelo e corpo."
),
(
    "Vitaminas e Suplementos",
    "Produtos utilizados para suplementação nutricional e fortalecimento da saúde."
),
(
    "Infantil",
    "Produtos destinados aos cuidados, higiene e alimentação de bebês e crianças."
);

INSERT INTO tb_produtos(name, brand, price, stock, category_id) VALUES
(
    "Dipirona 500mg",
    "Neo Química",
    12.90,
    150,
    UUID_TO_BIN('30c3fab9-52fa-11f1-935c-cc28aa7a7f3e')
),
(
    "Paracetamol 750mg",
    "Medley",
    18.50,
    120,
    UUID_TO_BIN('30c3fab9-52fa-11f1-935c-cc28aa7a7f3e')
),
(
    "Shampoo Anticaspa",
    "Clear",
    24.90,
    80,
    UUID_TO_BIN('30c3fee5-52fa-11f1-935c-cc28aa7a7f3e')
),
(
    "Sabonete Hidratante",
    "Dove",
    6.99,
    200,
    UUID_TO_BIN('30c3fee5-52fa-11f1-935c-cc28aa7a7f3e')
),
(
    "Base Líquida Matte",
    "Maybelline",
    45.90,
    60,
    UUID_TO_BIN('30c3ffd9-52fa-11f1-935c-cc28aa7a7f3e')
),
(
    "Vitamina C 1g",
    "Centrum",
    39.90,
    90,
    UUID_TO_BIN('30c40053-52fa-11f1-935c-cc28aa7a7f3e')
),
(
    "Fralda Descartável",
    "Pampers",
    69.90,
    70,
    UUID_TO_BIN('30c400c7-52fa-11f1-935c-cc28aa7a7f3e')
),
(
    "Pomada para Assaduras",
    "Hipoglós",
    22.50,
    55,
    UUID_TO_BIN('30c400c7-52fa-11f1-935c-cc28aa7a7f3e')
);

SELECT
BIN_TO_UUID(p.id) AS id,
p.name,
p.brand,
p.price,
p.stock,
c.name AS category_name,
c.description AS category_description
FROM tb_produtos p
INNER JOIN tb_categorias c ON p.category_id = c.id;

SELECT
BIN_TO_UUID(p.id) AS id,
p.name,
p.brand,
p.price,
p.stock,
c.name AS category_name,
c.description AS category_description
FROM tb_produtos p
INNER JOIN tb_categorias c ON p.category_id = c.id WHERE price > 50.00;

SELECT
BIN_TO_UUID(p.id) AS id,
p.name,
p.brand,
p.price,
p.stock,
c.name AS category_name,
c.description AS category_description
FROM tb_produtos p
INNER JOIN tb_categorias c ON p.category_id = c.id WHERE price BETWEEN 5.00 AND 60.00;

SELECT
BIN_TO_UUID(p.id) AS id,
p.name,
p.brand,
p.price,
p.stock,
c.name AS category_name,
c.description AS category_description
FROM tb_produtos p
INNER JOIN tb_categorias c ON p.category_id = c.id WHERE p.name LIKE "%c%";


