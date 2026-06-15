SELECT *
FROM amazon_sales;


-- query 1 - TOP 6 REVENUE-GENERATING STATES
WITH state_revenue AS (
    SELECT
        ship_state,
        SUM(amount) AS revenue
    FROM amazon_sales
    GROUP BY ship_state
)
SELECT
    ship_state,
    revenue,
    RANK() OVER (ORDER BY revenue DESC) AS state_rank
FROM state_revenue
LIMIT 6;


-- query 2 - TOP CITIES WITHIN STATES
SELECT
    ship_state,
    ship_city,
    SUM(amount) AS revenue,
    ROW_NUMBER() OVER(
        PARTITION BY ship_state
        ORDER BY SUM(amount) DESC
    ) AS city_rank
FROM amazon_sales
GROUP BY ship_state, ship_city;


-- query 3 - MONTH OVER MONTH REVENUE GROWTH

WITH monthly_sales AS (
    SELECT
        month_year,
        SUM(amount) AS revenue
    FROM amazon_sales
    GROUP BY month_year
)

SELECT
    month_year,
    revenue,
    LAG(revenue) OVER(ORDER BY month_year) AS previous_month,
    ROUND(
        (revenue - LAG(revenue) OVER(ORDER BY month_year))
        *100.0/
        LAG(revenue) OVER(ORDER BY month_year),
        2
    ) AS growth_percent
FROM monthly_sales;


-- query 4 - TOP 15 REVENUE CONTRIBUTIION BY STATE (%)
SELECT
    ship_state,
    SUM(amount) AS revenue,
    ROUND(
        100.0 * SUM(amount) /
        SUM(SUM(amount)) OVER(),
        2
    ) AS contribution_pct
FROM amazon_sales
GROUP BY ship_state
ORDER BY revenue DESC
LIMIT 15;


--query 5 - CUSTOMER VALUE RANKING
SELECT
    customer_segment,
    COUNT(*) AS orders,
    SUM(amount) AS revenue,
    DENSE_RANK() OVER(
        ORDER BY SUM(amount) DESC
    ) AS segment_rank
FROM amazon_sales
GROUP BY customer_segment;


--query 6 - ORDER STATUS CONTRIBUtION
SELECT
    status,
    COUNT(*) AS total_orders,
    ROUND(
        100.0 * COUNT(*) /
        SUM(COUNT(*)) OVER(),
        2
    ) AS percentage_share
FROM amazon_sales
GROUP BY status
ORDER BY total_orders DESC;


--query 7 - CATEGORY PERFORMANCE RANKING
SELECT
    product_category_group,
    SUM(amount) AS revenue,
    RANK() OVER(
        ORDER BY SUM(amount) DESC
    ) AS category_rank
FROM amazon_sales
GROUP BY product_category_group;


-- query 8 - HIGH VALUE ORDER DETECTION
SELECT
    order_id,
    amount,
    CASE
        WHEN amount >= 2000 THEN 'High Value'
        WHEN amount >= 1000 THEN 'Medium Value'
        ELSE 'Low Value'
    END AS order_type
FROM amazon_sales
ORDER BY amount DESC;

-- query 9 - CUSTOMER QUARTILE SEGMENTATION
SELECT
    order_id,
    amount,
    NTILE(4) OVER(ORDER BY amount DESC) AS customer_quartile
FROM amazon_sales;

-- query 10 - RUNNING REVENUE TREND 
SELECT
    month_year,
    SUM(amount) AS monthly_revenue,
    SUM(SUM(amount))
    OVER(
        ORDER BY MIN(month_number)
    ) AS cumulative_revenue
FROM amazon_sales
GROUP BY month_year;


