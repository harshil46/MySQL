-- Insert your first product into `products` with an explicit column list, then add 24 more products in a single multi-row INSERT, saving everything in 'kirana_data.sql'. Use at least 5 categories (one named Oils), unit_price 10 to 400, stock_qty 0 to 200, supplier_id 1 to 6, and give exactly 4 products an expiry_date before 2026-01-01. Confirm that `SELECT COUNT(*) FROM products;` returns 25. Hint: If you missed Session 2, create `products` and `suppliers` first
insert into Products(Product_id, Product_name, Category, Unit_price, Stock_qty, Expiry_date, Supplier_id) values
(1, 'Fortune Sunflower Oil', 'Oils', 150.00, 50, '2027-05-15', 1);

insert into Products(product_id, product_name, category, unit_price, stock_qty, expiry_date, supplier_id) values
(2, 'Tata Salt', 'Grocery', 25.00, 100, '2026-10-10', 2),
(3, 'Ashirvaad Atta', 'Flour', 220.00, 40, '2026-11-11', 3),
(4, 'India Gate Rice', 'Grains', 180.00, 60, NULL, 4),
(5, 'Amul Butter', 'Dairy', 55.00, 0, NULL, 5),
(6, 'Parle-G Biscuits', 'Snacks', 20.00, 120, '2026-05-05', 6),
(7, 'Saffola Gold Oil', 'Oils', 190.00, 30, '2026-04-04', 1),
(8, 'Toor Dal', 'Pulses', 140.00, 80, '2026-06-06', 2),
(9, 'Moong Dal', 'Pulses', 120.00, 90, '2026-10-01', 3),
(10, 'Sugar', 'Grocery', 45.00, 0, '2026-10-15', 4),
(11, 'Red Chilli Powder', 'Spices', 60.00, 70, '2026-02-21', 5),
(12, 'Turmeric Powder', 'Spices', 35.00, 100, NULL, 6),
(13, 'Groundnut Oil', 'Oils', 170.00, 45, NULL, 1),
(14, 'Maggi Noodles', 'Snacks', 15.00, 150, NULL, 2),
(15, 'Detergent Powder', 'Household', 110.00, 55, '2026-03-12', 3),
(16, 'Tea Powder', 'Beverages', 250.00, 35, '2026-03-15', 4),
(17, 'Coffee Powder', 'Beverages', 300.00, 25, '2026-01-23', 5),
(18, 'Coconut Oil', 'Oils', 130.00, 65, NULL, 6),
(19, 'Tomato Ketchup', 'Sauces', 75.00, 0, NULL, 1),
(20, 'Chana Dal', 'Pulses', 90.00, 85, NULL, 2),
(21, 'Wheat Flour', 'Flour', 160.00, 50, NULL, 3),
(22, 'Expired Biscuit Pack', 'Snacks', 20.00, 10, '2025-06-15', 4),
(23, 'Expired Milk Powder', 'Dairy', 180.00, 15, '2025-08-20', 5),
(24, 'Expired Juice', 'Beverages', 40.00, 20, '2025-10-10', 6),
(25, 'Expired Cooking Oil', 'Oils', 200.00, 30, '2025-12-15', 1);

select COUNT(*) from Products;


-- Add 6 suppliers to 'kirana_data.sql' with one multi-row INSERT into `suppliers`: supplier_id 1 to 6, five different cities, credit_days between 0 and 45 and a last_delivery_date in 2026. Run it and confirm that `SELECT COUNT(*) FROM suppliers;` returns 6. Constraint: Write the column names in the INSERT; do not rely on column order.
insert into Suppliers(Supplier_id, Supplier_name, City, Credit_days, Last_delivery_date) values
(1, 'Shree Traders', 'Ahmedabad', 15, '2026-01-15'),
(2, 'Ganesh Distributors', 'Rajkot', 30, '2026-02-10'),
(3, 'Sai Enterprises', 'Surat', 20, '2026-03-12'),
(4, 'Krishna Suppliers', 'Vadodara', 45, '2026-04-05'),
(5, 'Mahalaxmi Agencies', 'Surat', 10, '2026-05-20'),
(6, 'Om Wholesale', 'Ahmedabad', 0, '2026-06-18');

select COUNT(*) from Suppliers;


-- Write three UPDATE statements in 'kirana_data.sql' to prepare the store for Diwali: raise unit_price by 8% for the Oils category with `unit_price * 1.08`, set stock_qty to 100 for every product whose stock_qty is 0, and change the city of one supplier. Constraint: Every UPDATE needs a WHERE clause, and you must run a SELECT with the same WHERE first to see which rows will change.
SELECT * FROM products;


UPDATE products
SET unit_price = unit_price * 1.08
WHERE product_id > 0
AND category = 'Oils';


update Products 
set stock_qty = 100
where product_id > 0
and stock_qty = 0;


update Suppliers
set City='Surat'
where Supplier_id=1;

select * from Suppliers;


-- Delete the 4 expired products (expiry_date before 2026-01-01) from `products`: first run a SELECT with the same WHERE and confirm it returns exactly 4 rows, then run the DELETE, then confirm that `SELECT COUNT(*) FROM products;` returns 21. Save all three statements in 'kirana_data.sql'. Hint: If MySQL safe update mode blocks the DELETE, add the key to the condition, such as `WHERE product_id > 0 AND expiry_date < '2026-01-01'`.
delete from Products
where Product_id > 0
and Expiry_date < '2026-01-01';