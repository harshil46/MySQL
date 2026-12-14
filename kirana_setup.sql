create database kirana_db;

show databases;

use kirana_db;

-- Create the table `products` in kirana_db with product_id as the primary key, product_name (up to 60 characters, required), category (up to 30 characters), unit_price (up to 6 digits before the decimal point and 2 after), stock_qty (whole number), expiry_date and supplier_id (whole number). Add the statement to 'kirana_setup.sql' and run it. Hint: `NOT NULL` makes a column required, and `DECIMAL(8,2)` suits money
create table Products(Product_id int primary key, Product_name varchar(60), Category varchar(30), Unit_price decimal(8,2), Stock_qty bigint, Expiry_date date, Supplier_id int);


-- Create the table `suppliers` in 'kirana_setup.sql' with supplier_id as the primary key, supplier_name (required), city, credit_days and last_delivery_date, choosing a suitable data type for each. First run the statement with one comma missing and one data type misspelt (such as `VARCHR(40)`), and keep both failed attempts as commented lines above the working version, each with its exact error message beside it.
create table Suppliers(Supplier_id int primary key, Supplier_name varchar(20), City varchar(20), Credit_days int, Last_delivery_date date);


-- Rebuild kirana_db from scratch by adding `DROP DATABASE IF EXISTS kirana_db;`, then your CREATE DATABASE, USE or connect line and both CREATE TABLE statements to the top of 'kirana_setup.sql', so the file runs without errors in one go. End the file with commands that list the tables and show the structure of products, such as `SHOW TABLES;` and `DESCRIBE products;` or `\dt` and `\d products`. Hint: PostgreSQL cannot drop the database you are connected to, so start the run from the default 'postgres' database.
drop database if exists kirana_db;

create database kirana_db;

create table Products(Product_id int primary key, Product_name varchar(60), Category varchar(30), Unit_price decimal(8,2), Stock_qty bigint, Expiry_date date, Supplier_id int);
create table Suppliers(Supplier_id int primary key, Supplier_name varchar(20), City varchar(20), Credit_days int, Last_delivery_date date);

show tables;
desc products;
