CREATE DATABASE sales_analysis;
use sales_analysis;

SHOW DATABASES;

USE sales_analysis;
SELECT DATABASE();

CREATE TABLE customers(
  customer_id  INT primary KEY,
  customer_name  varchar(100),
  city            varchar(50),
  email           varchar(100)
  );
SHOW TABLES;

USE sales_analysis;

INSERT INTO customers(CUSTOMER_ID,CUSTOMER_NAME,CITY,EMAIL) 
VALUES
 (1,'rahul','hyderabad','rahul@gamil.com'),
(2,'priya','warangal','priya@gmail.com'),
(3,'arjun','vijayawada','arjun@gmail.com'),
(4,'sneha','hyderabad','sneha@gmail.com'),                                                                               
(5,'kiran','bangalore','kiran@gmail.com');

SELECT*FROM customers;

CREATE TABLE products(
product_id    INT PRIMARY KEY,
product_name   varchar(100),
category       varchar(50),
price          DECIMAL(10,2)
);
INSERT INTO products VALUES
(101,'laptop','electronics',45000),
(102,'mobile','electronics',25000),
 (103,'chair','furniture', 3000),                              
(104,'table','furniture', 5000),                             
 (105,'headphones','electronics',1500);       
                                      
SELECT*FROM products;
CREATE TABLE orders(
order_id INT PRIMARY KEY,
customer_id INT,
order_date   DATE,
total_amount DECIMAL(10,2),
foreign key(customer_id)
references customers(customer_id)
);

INSERT INTO orders VALUES
(1001,1,'2026-01-05',45000),
(1002,2,'2026-01-10',20000),
(1003,3,'2026-1-15',3000),
(1004,4,'2026-02-02',5000),
(1005,5,'2026-02-10',1500);

SELECT*FROM orders;
CREATE TABLE order_items(
order_item_id  INT PRIMARY KEY,
order_id    INT,
product_id   INT,
quantity INT,
price DECIMAL(10,2),
foreign key(order_id)
       references orders(order_Id),
 foreign key(product_id)
           references products(product_id)
 );          
       
INSERT INTO order_items values
(1,1001,101,1,45000),
(2,1002,102,2,20000),
(3,1003,103,3,3000),
(4,1004,104,4,5000),
(5,1005,105,5,1500);
 
SELECT*FROM order_items;

SELECT 
    c.customer_name,
    o.order_id,
     o.order_date,
     o.total_amount
 FROM customers AS C
 INNER JOIN orders AS o
 ON c.customer_id=o.customer_id;
 
SELECT
    p.category,
    SUM(oi.quantity * oi.price) AS total_sales
FROM products p
INNER JOIN order_items oi
    ON p.product_id = oi.product_id
GROUP BY p.category;	

SELECT
    SUM(quantity * price) AS total_sales,
    COUNT(*) AS total_items,
    AVG(quantity * price) AS average_sales
FROM order_items;

SELECT
    p.product_name,
    SUM(oi.quantity * oi.price) AS total_sales
FROM products p
INNER JOIN order_items oi
ON p.product_id = oi.product_id
GROUP BY p.product_name
ORDER BY total_sales DESC;

SELECT
    MONTH(order_date) AS sales_month,
    SUM(total_amount) AS monthly_sales
FROM orders
GROUP BY MONTH(order_date)
ORDER BY sales_month;

SELECT product_name, price
FROM products
WHERE price > (
    SELECT AVG(price)
    FROM products
);

SHOW DATABASES;

USE sales_analysis;
SHOW TABLES;

-- Business question 1:
-- find the highest-spending customer?
SELECT 
c.customer_name,
SUM(o.total_amount) AS total_spending 
FROM customers c
JOIN orders o
ON c.customer_id=o.customer_id
GROUP BY c.customer_name
ORDER BY total_spending DESC
limit 1;

-- business question 2:
-- city has the most customers?
SELECT 
city,
count(*) AS total_customers
FROM customers
GROUP BY city
ORDER BY total_customers DESC
LIMIT 1;

-- Business question 3:
-- find customers spensind above average order amount?
SELECT
c.customer_name,
o.total_amount
FROM customers c
JOIN orders o
ON c.customer_id=o.customer_id
WHERE O.total_amount >(
  select AVG (total_amount)
  FROM orders
  );
  -- Business question 4:
  -- Monthly sales analysis?
  SELECT 
  MONTH(order_date)AS sales_month,
  SUM(total_amount)AS monthly_sales
  FROM orders
  GROUP BY MONTH(order_date)
  ORDER BY sales_month;
  
  -- final sales summary 
  SELECT 
  SUM(total_amount) AS total_revenue,
  COUNT(order_id) AS TOTAL_orders,
  AVG(total_amount) AS AVERAGE_order_value
  FROM orders;
  
  --END of sales Analysis Project
  
  
  
  
  











