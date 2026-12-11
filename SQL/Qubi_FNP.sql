create database fnpdataset;
use fnpdataset;
select count(*) from orders;
SELECT * from products;
SELECT * FROM orders;
SELECT DISTINCT(occasion) from orders;
-- 1. Total Revenue
SELECT SUM(quantity * price) AS Revenue FROM orders as o
left join products as p
on o.product_id = p.product_id;

ALTER TABLE products
RENAME COLUMN `Price (INR)` to Price;

SELECT * FROM orders;

-- 2.  Average Order and Delivery Time
SELECT AVG(datediff(str_to_date(delivery_date,'%d-%m-%Y'), str_to_date(order_date,'%d-%m-%Y'))) as Divery_Time
FROM orders;

SELECT * FROM orders;

-- 3. Monthly Sales Performance
SELECT SUM(quantity * price) AS Revenue,
monthname(str_to_date(order_date,'%d-%m-%Y')) AS Month_ 
FROM orders as o
left join products as p
on o.product_id = p.product_id
where 2023=year(str_to_date(order_date,'%d-%m-%Y'))
GROUP BY month_;

SELECT * FROM products;

-- 4. Top Products by Revenue:
SELECT SUM(quantity * price) AS Revenue,
product_name
FROM orders as o
LEFT JOIN products as p
on o.product_id = p.product_id
GROUP BY Product_Name
ORDER BY revenue DESC
LIMIT 10;

SELECT distinct(product_name)
FROM products;

-- 5. Customer Spending Analysis:
SELECT SUM(quantity * price) / (SELECT COUNT(customer_id) FROM orders) AS Avg_Spending
FROM orders as o
LEFT JOIN products as p
on o.product_id = p.product_id;

-- 6. Sales Performance by Top 5 Product:
SELECT SUM(quantity * price) AS Revenue,
product_name
FROM orders as o
LEFT JOIN products as p
on o.product_id = p.product_id
GROUP BY Product_Name
ORDER BY revenue DESC
LIMIT 5;
DROP TABLE CUSTOMERS;
SELECT * FROM customers;
select * from orders;

-- 7. Top 10 Cities by Number of Orders:
SELECT COUNT(order_id) AS Order_place,location from orders
GROUP BY location
ORDER BY Order_place desc
LIMIT 10;

-- 8. Order Quantity vs. Delivery Time:
SELECT AVG(datediff(str_to_date(delivery_date,'%d-%m-%Y'), str_to_date(order_date,'%d-%m-%Y'))) as Divery_Time,quantity
FROM orders
group by quantity;

SELECT * FROM orders;
SELECT * FROM products;

-- 9. Revenue Comparison Between Occasions: 
SELECT o.occasion,
SUM(quantity * price) AS Revenue
FROM orders AS o LEFT JOIN products AS p
ON o.product_id = p.product_id
GROUP BY occasion ORDER BY Revenue DESC;

SELECT * FROM products;

-- 10. Product Popularity by Occasion: 
WITH cte1 AS (
SELECT o.occasion,
SUM(quantity * price) AS Revenue,p.product_name
FROM orders AS o LEFT JOIN products AS p
ON o.product_id = p.product_id
GROUP BY occasion , product_name ORDER BY Revenue DESC),

cte2 AS(
SELECT occasion,product_name,
RANK() OVER (PARTITION BY occasion ORDER BY revenue) AS Popularity_Rank
FROM cte1)

select * from cte2 where Popularity_Rank<=3 order by occasion,Popularity_Rank 







