--creating data base for sales
create database amazone_sales;

--after switching database 

--create table 
DROP TABLE IF EXISTS amazon_sales;

CREATE TABLE amazon_sales (
    order_id VARCHAR(50),
    order_date DATE,
    
    status VARCHAR(50),
    fulfillment VARCHAR(50),
    ship_service_level VARCHAR(50),
    
    style VARCHAR(50),
    category VARCHAR(50),
    size VARCHAR(20),
    
    courier_status VARCHAR(50),
    
    qty INT,
    amount DECIMAL(10,2),
    
    ship_city VARCHAR(50),
    ship_state VARCHAR(50),
    ship_postal_code VARCHAR(20),
    
    year INT,
    month VARCHAR(20),
    month_year VARCHAR(20),
    month_number INT,
    
    customer_segment VARCHAR(20),
    product_category_group VARCHAR(50)
);

--import data into amazon_sales table
COPY amazon_sales
FROM '‪D:\Amazon Sale Report.csv'
DELIMITER ','
CSV HEADER;


