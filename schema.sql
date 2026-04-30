CREATE DATABASE ecommerce_analysis;
USE ecommerce_analysis;

CREATE TABLE customer (
    customerid INT PRIMARY KEY,
    customername VARCHAR(100),
    region VARCHAR(50),
    signupdate DATE
);

CREATE TABLE product (
    productid INT PRIMARY KEY,
    productname VARCHAR(100),
    category VARCHAR(50),
    price DECIMAL(10,2)
);

CREATE TABLE transactions (
    transactionid INT PRIMARY KEY,
    customerid INT,
    productid INT,
    price DECIMAL(10,2),
    totalvalue DECIMAL(10,2),
    quantity INT,
    transactiondate DATE,
    FOREIGN KEY (customerid) REFERENCES customer(customerid),
    FOREIGN KEY (productid) REFERENCES product(productid)
);