CREATE DATABASE db_ecommerce;

USE db_ecommerce;

CREATE TABLE products (
	id BINARY(16) PRIMARY KEY DEFAULT (UUID_TO_BIN(UUID())) ,
    name VARCHAR(255) NOT NULL,
    sku VARCHAR(50) UNIQUE NOT NULL,
	gtin VARCHAR(30) UNIQUE NOT NULL,
    price DECIMAL(6,2) NOT NULL
);

INSERT INTO products (name, sku, gtin, price) VALUES 
("Chocolate Snickers Dark 42g", "ef89928", "00012994399446", 4.95),
("Refrigerante Guaraná Zero 2L", "op89926", "00012994757746", 10.95),
("Chocolate KitKat 41.5g", "ab12345", "00034000123456", 4.50),
("Refrigerante Coca-Cola Lata 350ml", "cd67890", "07891012345678", 5.29),
("Salgadinho Doritos Nacho 140g", "gh11223", "07654321098765", 9.99),
("Biscoito Oreo 90g", "ij44556", "00076221012345", 3.99),
("Suco Del Valle Laranja 1L", "kl77889", "07891234567890", 6.79),
("Água Mineral Sem Gás 500ml", "mn99001", "07894561237890", 2.49);

SELECT BIN_TO_UUID(id) as id, name, sku, gtin, price FROM products;

SELECT BIN_TO_UUID(id) as id, name, sku, gtin, price FROM products WHERE price > 500;
SELECT BIN_TO_UUID(id) as id, name, sku, gtin, price FROM products WHERE price < 500;

UPDATE products SET name = "Chocolate Snickers Sabores 42g", price = 4.49 WHERE id = UUID_TO_BIN("85bb8ee7-508c-11f1-935c-cc28aa7a7f3e");

