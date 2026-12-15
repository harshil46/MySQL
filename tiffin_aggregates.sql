-- Add a NULL handling query to 'tiffin_aggregates.sql' that returns avg_rating (`ROUND(AVG(rating), 2)`), avg_rating_null_as_zero (`ROUND(AVG(COALESCE(rating, 0)), 2)`) and unrated_orders (orders where `rating IS NULL`). Run it and confirm unrated_orders equals total_orders minus rated_orders from your first query. Hint: `COUNT(*)` counts rows, but `COUNT(column)` skips NULLs.
show tables;

SELECT
    ROUND(AVG(rating), 2) AS avg_rating,
    ROUND(AVG(COALESCE(rating, 0)), 2) AS avg_rating_null_as_zero,
    COUNT(*) - COUNT(rating) AS unrated_orders
FROM tiffin_orders;


-- Finish 'tiffin_aggregates.sql' with a business report for Jain meals ordered in February 2026 only: 
-- total orders, revenue, average rating and slowest delivery, using WHERE with BETWEEN and the same aggregate functions, 
-- with a clear alias on every column. Run the whole file top to bottom. Constraint: Do not use GROUP BY; it is taught in the next session.
select COUNT(*) AS total_orders, SUM(quantity * price_inr) AS revenue, AVG(rating) AS average_rating, MAX(delivery_minutes) AS slowest_delivery_minutes
from tiffin_orders 
where meal_type = 'Jain' and order_date between '2026-02-01' and '2026-03-01';


-- Update `tiffin_orders` so rating becomes NULL for every order with delivery_minutes above 60, since late customers skip rating.
-- Then create 'tiffin_aggregates.sql' with one query returning COUNT(*) as total_orders and COUNT(rating) as rated_orders, and save both numbers as comments. Constraint: Run a SELECT with the same WHERE before the UPDATE, and the UPDATE must have a WHERE clause.
SELECT *
FROM tiffin_orders
WHERE delivery_minutes > 60;

UPDATE tiffin_orders
SET rating = NULL
WHERE delivery_minutes > 60
  AND order_id IN (
      SELECT order_id
      FROM (
          SELECT order_id
          FROM tiffin_orders
          WHERE delivery_minutes > 60
      ) AS late_orders
  );
  

-- Add one KPI query to 'tiffin_aggregates.sql' that returns SUM(quantity * price_inr) as revenue_inr, AVG(price_inr) as avg_price_inr rounded to 2 decimals, MIN(delivery_minutes) as fastest_min and MAX(delivery_minutes) as slowest_min across all orders. Run it and save the single result row as a comment. Hint: `ROUND(value, 2)` rounds a number to 2 decimals.
SELECT
    SUM(quantity * price_inr) AS revenue_inr,
    ROUND(AVG(price_inr), 2) AS avg_price_inr,
    MIN(delivery_minutes) AS fastest_min,
    MAX(delivery_minutes) AS slowest_min
FROM tiffin_orders;