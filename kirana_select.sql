create database Products;

create table Products(Product_id int primary key, Product_name varchar(255), Category varchar(255), Unit_price decimal(5,2), Stock_qty bigint, Expiry_date date, Supplier_id int);
insert into Products(Product_id, Product_name, Category, Unit_price, Stock_qty, Expiry_date, Supplier_id) values
(1, 'Basmati Rice', 'Grains', 120, 50, '2027-06-15', 101),
(2, 'Wheat Flour', 'Grains', 45, 80, '2027-04-10', 102),
(3, 'Toor Dal', 'Pulses', 150, 40, '2027-05-20', 103),
(4, 'Moong Dal', 'Pulses', 110, 35, '2027-05-15', 103),
(5, 'Sugar', 'Grocery', 45, 100, '2028-01-10', 104),
(6, 'Salt', 'Grocery', 20, 120, '2028-02-15', 104),
(7, 'Sunflower Oil', 'Oil', 140, 60, '2027-08-20', 105),
(8, 'Mustard Oil', 'Oil', 160, 45, '2027-09-10', 105),
(9, 'Tea Powder', 'Beverages', 250, 30, '2027-07-15', 106),
(10, 'Coffee', 'Beverages', 350, 25, '2027-06-20', 106),
(11, 'Milk', 'Dairy', 30, 50, '2026-12-20', 107),
(12, 'Butter', 'Dairy', 55, 40, '2026-12-25', 107),
(13, 'Biscuits', 'Snacks', 20, 90, '2027-03-15', 108),
(14, 'Chips', 'Snacks', 20, 75, '2027-02-20', 108),
(15, 'Soap', 'Personal Care', 35, 65, '2028-05-10', 109),
(16, 'Shampoo', 'Personal Care', 120, 30, '2028-04-15', 109),
(17, 'Toothpaste', 'Personal Care', 60, 45, '2028-03-20', 109),
(18, 'Maida', 'Grains', 40, 55, '2027-05-10', 102),
(19, 'Chana Dal', 'Pulses', 90, 50, '2027-06-10', 103),
(20, 'Pickle', 'Grocery', 85, 35, '2027-10-15', 104),
(21, 'Cold Drink', 'Beverages', 40, 70, '2027-04-20', 110);

select * from Products;

select Product_name, Category, Unit_price from Products;

-- Add two DISTINCT queries to 'kirana_select.sql': one listing the unique categories in `products` and one listing the unique category and supplier_id pairs. Write the number of rows each returned in a comment. Constraint: Do not use GROUP BY or any aggregate function; they are taught later.</p>
SELECT distinct Category FROM Products;

SELECT distinct Category, Supplier_id FROM Products;

-- Add a stock-value query to 'kirana_select.sql' that returns product_name AS item, unit_price AS price_inr and unit_price * stock_qty AS stock_value_inr, limited to the first 5 rows with `LIMIT 5`. Run it and paste the 5 result rows as a comment.
SELECT Product_name as Item, Unit_price as Price_inr, Unit_price * Stock_qty as Stock_value_inr 
FROM Products
LIMIT 5;


