SELECT *
FROM amazon_sales;

--query 1 -- total revenue
SELECT SUM(amount)
AS total_revenue
FROM amazon_sales;


--query 2 --total orders
SELECT COUNT (distinct order_id)
AS total_orders
FROM amazon_sales;


--query 3 --monthly revenue trend
SELECT month_year ,SUM(amount)
AS revenue
FROM amazon_sales
GROUP BY month_year
ORDER BY MIN(month_number);


--query 4 --revenue by product category
SELECT
product_category_group,
SUM(amount) AS revenue
FROM amazon_sales
GROUP BY product_category_group
ORDER BY revenue DESC;


--query 5 --customer segmentation performance
SELECT customer_segment ,
COUNT (*)AS total_orders ,
SUM (amount) AS revenue
FROM amazon_sales
GROUP BY customer_segment
ORDER BY revenue DESC;


--query 6 --order status analysis
SELECT
status,
COUNT(*) AS total_orders
FROM amazon_sales
GROUP BY status
ORDER BY total_orders DESC;


--query 7 --top 10 cities by revenue
SELECT ship_city ,
SUM(amount) AS revenue
FROM amazon_sales
GROUP BY ship_city
ORDER BY revenue DESC
limit 10;


--query 8 --AVERAGE ORDER VALUE (AOV)
SELECT SUM(amount)/COUNT(DISTINCT order_id)
AS Avg_order_value
FROM amazon_sales;


--query 9 --top 5 states by sales
SELECT ship_state ,
SUM(amount) AS revenue
FROM amazon_sales
GROUP BY ship_state
ORDER BY revenue DESC
limit 5;


--query 10 --high value order (TOP transactions)
SELECT order_id , amount
FROM amazon_sales
ORDER BY amount DESC
limit 10 ;


--query 11 --revenue contribution by category (%)
SELECT product_category_group,
SUM(amount)AS revenue,
ROUND(100.0 * SUM(amount)/SUM(SUM(amount))over (),2)AS
percentage_contribution
FROM amazon_sales
GROUP BY product_category_group
ORDER BY revenue DESC;

