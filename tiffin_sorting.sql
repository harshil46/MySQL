create database tiffin;

create table tiffin_sorting(Order_id int primary key, Customer_name varchar(100), Price_inr int, Order_date date, Area varchar(100), Meal_type varchar(100), Delivery_minutes varchar(100), Rating int);
insert into tiffin_sorting(Order_id, Customer_name, Price_inr, Order_date, Area, Meal_type, Delivery_minutes, Rating) values
    (1013, 'Krishna', 350, '2026-12-11', 'Aundh', 'Biryani', 40, 5),
    (1014, 'Ira', 205, '2026-12-02', 'Pimple Saudagar', 'Biryani', 22, 5),
    (1015, 'Atharv', 290, '2026-11-29', 'Wakad', 'Snacks', 19, 5),
    (1016, 'Saanvi', 110, '2026-10-18', 'Baner', 'Snacks', 45, 3),
    (1017, 'Advik', 225, '2026-12-06', 'Aundh', 'Thali', 25, 5),
    (1018, 'Kiara', 185, '2026-11-21', 'Pimple Saudagar', 'Thali', 33, 5),
    (1019, 'Dhruv', 270, '2026-12-07', 'Wakad', 'Biryani', 29, 5),
    (1020, 'Pari', 155, '2026-11-15', 'Baner', 'Biryani', 20, 4),
    (1021, 'Rudra', 330, '2026-12-04', 'Aundh', 'Thali', 17, 5),
    (1022, 'Navya', 145, '2026-10-25', 'Wakad', 'Snacks', 36, 4),
    (1023, 'Yuvaan', 250, '2026-12-11', 'Pimple Saudagar', 'Biryani', 23, 5),
    (1024, 'Tara', 200, '2026-11-30', 'Baner', 'Thali', 31, 5),
    (1025, 'Om', 315, '2026-12-09', 'Wakad', 'Thali', 27, 5),
    (1026, 'Riya', 130, '2026-11-03', 'Aundh', 'Snacks', 14, 5),
    (1027, 'Shaurya', 275, '2026-12-08', 'Pimple Saudagar', 'Thali', 34, 4),
    (1028, 'Aanya', 190, '2026-11-26', 'Baner', 'Biryani', 16, 5),
    (1029, 'Neil', 295, '2026-12-10', 'Aundh', 'Biryani', 26, 5),
    (1030, 'Mira', 160, '2026-11-10', 'Wakad', 'Thali', 39, 5);
    
select * from tiffin_sorting;

-- Create 'tiffin_sorting.sql' with three queries on `tiffin_orders` that show order_id, customer_name and price_inr, sorted by price_inr ascending, by price_inr descending, and by order_date descending. Run each one. Hint: If you missed Session 5, create `tiffin_orders` with at least 30 INSERT rows of your own before starting.
select Order_id, Customer_name, Price_inr from tiffin_sorting 
order by Price_inr ASC;

select Order_id, Customer_name, Price_inr from tiffin_sorting 
order by Price_inr DESC;

select Order_id, Customer_name, Price_inr from tiffin_sorting 
order by Order_date DESC;



-- Add a dispatch-list query to 'tiffin_sorting.sql' that sorts orders by area ascending, then meal_type ascending, then delivery_minutes descending, and shows area, meal_type, delivery_minutes and order_id. Run it and check that all rows of one area sit together. Constraint: Use one ORDER BY clause with three columns, not three separate queries.
select Area, Meal_type, Delivery_minutes, Order_id from tiffin_sorting
order by Area ASC, Meal_type ASC, Delivery_minutes DESC;


-- Add three top-record queries to 'tiffin_sorting.sql' using ORDER BY with LIMIT: the 10 most expensive orders, the 5 fastest deliveries among orders rated 5, and the 5 most recent orders. Run them and write the lowest and highest value shown in each result as a comment. Hint: LIMIT goes after ORDER BY, and WHERE goes before it.
select * from tiffin_sorting
order by Price_inr DESC
LIMIT 10;

select * from tiffin_sorting where Rating = 5
order by Delivery_minutes ASC
LIMIT 5;

select * from tiffin_sorting 
order by Order_date DESC
LIMIT 5;


-- Finish 'tiffin_sorting.sql' with a leaderboard query for the 10 highest-priced orders that returns the same rows in the same order every time: sort by price_inr descending, then order_id ascending to break ties, list named columns instead of `*`, and give price_inr the alias top_price_inr. Run it twice and save the 10 order_id values as a comment.
select Order_id, Customer_name,  Price_inr as top_price_inr from tiffin_sorting 
order by Price_inr DESC, Order_id ASC
LIMIT 10;