CREATE DATABASE IF NOT EXISTS printflex CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE printflex;
CREATE TABLE IF NOT EXISTS products (
 id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
 sku VARCHAR(40) NOT NULL UNIQUE,
 name VARCHAR(120) NOT NULL,
 description TEXT,
 price DECIMAL(10,2) NOT NULL,
 active BOOLEAN NOT NULL DEFAULT TRUE,
 created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE IF NOT EXISTS inventory (
 id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
 product_sku VARCHAR(40) NOT NULL,
 color VARCHAR(40) NOT NULL,
 size VARCHAR(8) NOT NULL,
 quantity INT UNSIGNED NOT NULL DEFAULT 0,
 UNIQUE KEY uq_inventory_variant(product_sku,color,size),
 CONSTRAINT fk_inventory_product FOREIGN KEY(product_sku) REFERENCES products(sku)
);
CREATE TABLE IF NOT EXISTS orders (
 id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
 order_number VARCHAR(40) NOT NULL UNIQUE,
 customer_name VARCHAR(120) NOT NULL,
 email VARCHAR(190) NOT NULL,
 phone VARCHAR(30) NOT NULL,
 city VARCHAR(100) NOT NULL,
 address VARCHAR(500) NOT NULL,
 notes TEXT,
 total DECIMAL(10,2) NOT NULL,
 status ENUM('Commande reçue','En préparation','Impression DTF','Contrôle qualité','Expédiée','Annulée') NOT NULL DEFAULT 'Commande reçue',
 created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
 updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);
CREATE TABLE IF NOT EXISTS order_items (
 id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
 order_id BIGINT UNSIGNED NOT NULL,
 sku VARCHAR(40) NOT NULL,
 product_name VARCHAR(120) NOT NULL,
 unit_price DECIMAL(10,2) NOT NULL,
 quantity INT UNSIGNED NOT NULL,
 color VARCHAR(40) NOT NULL,
 size VARCHAR(8) NOT NULL,
 design_text VARCHAR(100),
 design_id BIGINT UNSIGNED NULL,
 CONSTRAINT fk_order_items_order FOREIGN KEY(order_id) REFERENCES orders(id) ON DELETE CASCADE
);
INSERT INTO products(sku,name,description,price) VALUES ('PF-TSH-001','Classic Cotton Tee','T-shirt manches courtes, col rond, coupe classique, 100 % coton 180 g/m²',149.00) ON DUPLICATE KEY UPDATE name=VALUES(name),description=VALUES(description);
