CREATE DATABASE e_commerce_system;


CREATE TABLE STORE (
    id INT PRIMARY KEY,
    name VARCHAR(100),
    city VARCHAR(100),
    address VARCHAR(200),
    manager_id INT UNIQUE
);

CREATE TABLE EMPLOYEE (
    id INT PRIMARY KEY,
    name VARCHAR(100),
    role VARCHAR(50),
    store_id INT,
    FOREIGN KEY (store_id) REFERENCES STORE(id)
);

ALTER TABLE STORE
ADD CONSTRAINT fk_manager
FOREIGN KEY (manager_id) REFERENCES EMPLOYEE(id);

CREATE TABLE CUSTOMER (
    id INT PRIMARY KEY,
    name VARCHAR(100),
    email VARCHAR(100) UNIQUE,
    phone VARCHAR(20),
    address VARCHAR(200)
);

CREATE TABLE PRODUCT (
    id INT PRIMARY KEY,
    name VARCHAR(100),
    price DECIMAL(10,2),
    stock_quantity INT,
    category VARCHAR(50),
    store_id INT,
    FOREIGN KEY (store_id) REFERENCES STORE(id)
);

CREATE TABLE `ORDER` (
    id INT PRIMARY KEY,
    order_date DATE,
    total_amount DECIMAL(10,2),
    status VARCHAR(50),
    customer_id INT,
    FOREIGN KEY (customer_id) REFERENCES CUSTOMER(id)
);

CREATE TABLE PAYMENT (
    payment_id INT PRIMARY KEY,
    amount DECIMAL(10,2),
    payment_method VARCHAR(50),
    order_id INT UNIQUE,
    FOREIGN KEY (order_id) REFERENCES `ORDER`(id)
);

CREATE TABLE SHIPMENT (
    shipment_id INT PRIMARY KEY,
    shipment_date DATE,
    delivery_date DATE,
    shipment_status VARCHAR(50),
    order_id INT UNIQUE,
    FOREIGN KEY (order_id) REFERENCES `ORDER`(id)
);

CREATE TABLE ORDER_ITEM (
    order_id INT,
    product_id INT,
    quantity INT,
    subtotal DECIMAL(10,2),
    PRIMARY KEY (order_id, product_id),
    FOREIGN KEY (order_id) REFERENCES `ORDER`(id),
    FOREIGN KEY (product_id) REFERENCES PRODUCT(id)
);