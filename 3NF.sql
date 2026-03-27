CREATE DATABASE IF NOT EXISTS store_db_3nf;
USE store_db_3nf;

CREATE TABLE clients (
                         client_id INT AUTO_INCREMENT PRIMARY KEY,
                         client_name VARCHAR(100) NOT NULL,
                         client_address VARCHAR(150) NOT NULL
);

CREATE TABLE products (
                          product_ID INT AUTO_INCREMENT PRIMARY KEY,
                          product_Name VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE Orders (
                        order_id INT PRIMARY KEY,
                        order_date DATE NOT NULL,
                        client_id INT,
                        FOREIGN KEY (client_id) REFERENCES clients(client_id)
);

CREATE TABLE order_items (
                             order_id INT,
                             product_id INT,
                             quantity INT NOT NULL,
                             PRIMARY KEY (order_id, product_id),
                             FOREIGN KEY (order_id) REFERENCES orders(order_id) ON DELETE CASCADE,
                             FOREIGN KEY (product_id) REFERENCES products(product_id)
);