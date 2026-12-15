-- Create 'tiffin_groups.sql' with a query on `tiffin_orders` 
-- that returns one row per area with orders (COUNT), revenue_inr (SUM of quantity * price_inr) and avg_rating, sorted by revenue_inr descending. 
-- Confirm it returns exactly 8 rows. Hint: Every non-aggregated column in SELECT must also be in GROUP BY, or PostgreSQL will refuse the query.
SELECT area, COUNT(*) AS total_orders, SUM(quantity * price_inr) AS revenue_inr, ROUND(AVG(rating), 2) AS avg_rating
FROM tiffin_orders
GROUP BY area
ORDER BY revenue_inr DESC;


-- Add a query to 'tiffin_groups.sql' that groups orders by area and meal_type and returns orders, total_quantity and avg_delivery_minutes rounded to 1 decimal, 
-- sorted by area then meal_type. Run it and write the row count in a comment; it should be at most 32.
SELECT area, meal_type, COUNT(*) AS orders, SUM(quantity) AS total_quantity, ROUND(AVG(delivery_minutes), 1) AS avg_delivery_minutes
FROM tiffin_orders
GROUP BY area, meal_type
ORDER BY area, meal_type;


-- Add a HAVING query to 'tiffin_groups.sql' that lists areas with at least 30 orders and an average delivery_minutes above 40. 
-- If it returns fewer than 2 or more than 5 areas, change the two thresholds until it returns between 2 and 5, and keep the final values with the area names as a comment.
SELECT area, COUNT(*) AS orders, ROUND(AVG(delivery_minutes), 1) AS delivery_minutes
FROM tiffin_orders
GROUP BY area
HAVING COUNT(*) >= 30 AND AVG(delivery_minutes) > 40
ORDER BY area;


-- Finish 'tiffin_groups.sql' with a report named february_area_report: for orders dated in February 2026 only (filtered with WHERE), 
-- return per-area orders and revenue_inr, keep only areas whose revenue_inr is above 5000 using HAVING (adjust the amount so 2 to 6 areas remain), 
-- and sort by revenue_inr descending. Run the file top to bottom. Hint: WHERE filters rows before grouping; HAVING filters groups after the aggregates are calculated.
SELECT area, COUNT(*) AS orders, SUM(quantity * price_inr) AS revenue_inr
FROM tiffin_orders
WHERE order_date BETWEEN '2026-02-01' AND '2026-03-01'
GROUP BY area
HAVING SUM(quantity * price_inr) > 5000
ORDER BY revenue_inr DESC;

