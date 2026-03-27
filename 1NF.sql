CREATE DATABASE IF NOT EXISTS store_db_1nf;
USE store_db_1nf;

CREATE TABLE orders (
                            order_id INT,
                            product_name VARCHAR(100),
                            quantity INT,
                            client_address VARCHAR(150),
                            order_date DATE,
                            client_name VARCHAR(100),
                            PRIMARY KEY (order_id, product_name)
);