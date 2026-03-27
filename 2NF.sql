CREATE DATABASE IF NOT EXISTS store_db_2nf;
USE store_db_2nf;

CREATE TABLE orders (
                        order_id INT PRIMARY KEY,
                        order_date DATE,
                        client_name VARCHAR(100),
                        client_address VARCHAR(150)
);

CREATE TABLE order_details (
                               order_id INT,
                               product_name VARCHAR(100),
                               quantity INT,
                               PRIMARY KEY (order_id, product_name),
                               FOREIGN KEY (order_id) REFERENCES orders(order_id) ON DELETE CASCADE
);