CREATE DATABASE db_pizzaria_legal;

USE db_pizzaria_legal;

CREATE TABLE tb_categorias(
	id BINARY(16) PRIMARY KEY DEFAULT (UUID_TO_BIN(UUID())),
    name VARCHAR(100) UNIQUE NOT NULL,
    description VARCHAR(250) NOT NULL    
);

CREATE TABLE tb_pizzas(
	id BINARY(16) PRIMARY KEY DEFAULT (UUID_TO_BIN(UUID())),
    name VARCHAR(255) UNIQUE NOT NULL,
    ingredients VARCHAR(255) NOT NULL,
    size VARCHAR(20) NOT NULL,
    price DECIMAL(4,2) NOT NULL,
    category_id BINARY(16) NOT NULL,
    FOREIGN KEY (category_id) REFERENCES tb_categorias(id)
);

INSERT INTO tb_categorias(name, description) VALUES
("Tradicional", "Pizzas com sabores clássicos e mais populares da pizzaria, preparadas com ingredientes tradicionais."),
("Doce", "Pizzas preparadas com ingredientes doces, como chocolates, frutas, leite condensado e cremes especiais."),
("Vegetariana", "Pizzas sem carne, elaboradas com vegetais, legumes, queijos e ingredientes de origem vegetal."),
("Especial", "Pizzas com combinações diferenciadas e receitas exclusivas da pizzaria, utilizando ingredientes selecionados."),
("Premium", "Pizzas produzidas com ingredientes nobres e de alta qualidade, oferecendo sabores sofisticados e gourmet.");

INSERT INTO tb_pizzas(name, ingredients, size, price, category_id) VALUES
(
    "Calabresa",
    "Molho de tomate, mussarela, calabresa e cebola",
    "Grande",
    45.90,
    UUID_TO_BIN('d50e13d6-52f2-11f1-935c-cc28aa7a7f3e')
),
(
    "Frango com Catupiry",
    "Molho de tomate, frango desfiado, catupiry e orégano",
    "Grande",
    49.90,
    UUID_TO_BIN('d50e13d6-52f2-11f1-935c-cc28aa7a7f3e')
),
(
    "Chocolate com Morango",
    "Chocolate ao leite, morango e leite condensado",
    "Média",
    54.90,
    UUID_TO_BIN('d50e19ff-52f2-11f1-935c-cc28aa7a7f3e')
),
(
    "Banana com Canela",
    "Banana, açúcar, canela e leite condensado",
    "Média",
    47.50,
    UUID_TO_BIN('d50e19ff-52f2-11f1-935c-cc28aa7a7f3e')
),
(
    "Vegetais Grelhados",
    "Abobrinha, berinjela, tomate cereja e mussarela",
    "Grande",
    52.90,
    UUID_TO_BIN('d50e1b79-52f2-11f1-935c-cc28aa7a7f3e')
),
(
    "Moda da Casa",
    "Mussarela, bacon, tomate seco, rúcula e parmesão",
    "Grande",
    58.90,
    UUID_TO_BIN('d50e1c64-52f2-11f1-935c-cc28aa7a7f3e')
),
(
    "Camarão Especial",
    "Camarão, catupiry, parmesão e ervas finas",
    "Grande",
    69.90,
    UUID_TO_BIN('d50e1d3e-52f2-11f1-935c-cc28aa7a7f3e')
),
(
    "Parma Gourmet",
    "Presunto parma, rúcula, tomate seco e mussarela de búfala",
    "Grande",
    74.90,
    UUID_TO_BIN('d50e1d3e-52f2-11f1-935c-cc28aa7a7f3e')
);

SELECT
BIN_TO_UUID(p.id) AS id,
p.name,
p.ingredients,
p.size,
p.price,
c.name AS category_name,
c.description AS category_description
FROM tb_pizzas p
INNER JOIN tb_categorias c ON p.category_id = c.id;

SELECT
BIN_TO_UUID(p.id) AS id,
p.name,
p.ingredients,
p.size,
p.price,
c.name AS category_name,
c.description AS category_description
FROM tb_pizzas p
INNER JOIN tb_categorias c ON p.category_id = c.id WHERE price > 45.00;

SELECT
BIN_TO_UUID(p.id) AS id,
p.name,
p.ingredients,
p.size,
p.price,
c.name AS category_name,
c.description AS category_description
FROM tb_pizzas p
INNER JOIN tb_categorias c ON p.category_id = c.id WHERE price BETWEEN 50.00 AND 100.00;

SELECT
BIN_TO_UUID(p.id) AS id,
p.name,
p.ingredients,
p.size,
p.price,
c.name AS category_name,
c.description AS category_description
FROM tb_pizzas p
INNER JOIN tb_categorias c ON p.category_id = c.id WHERE p.name LIKE "%M%";

SELECT
BIN_TO_UUID(p.id) AS id,
p.name,
p.ingredients,
p.size,
p.price,
c.name AS category_name,
c.description AS category_description
FROM tb_pizzas p
INNER JOIN tb_categorias c ON p.category_id = c.id WHERE c.name = "Premium";
