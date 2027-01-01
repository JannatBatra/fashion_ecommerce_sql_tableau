-- CREATE DATABASE fashion_sql;
-- USE fashion_sql;

-- CREATE TABLE products (
--   id INT PRIMARY KEY,
--   cost DECIMAL(12,6),
--   category VARCHAR(100),
--   name VARCHAR(255),
--   brand VARCHAR(100),
--   retail_price DECIMAL(10,2),
--   department VARCHAR(50),
--   sku VARCHAR(50),
--   distribution_center_id INT
-- );
-- DESCRIBE products;
-- SELECT COUNT(*) FROM products;
-- SELECT * FROM products LIMIT 10;

-- users table
-- CREATE TABLE users (
-- id INT PRIMARY KEY, 
-- first_name VARCHAR(100),
-- last_name VARCHAR(100),
-- email VARCHAR(150),
-- age INT,
-- gender VARCHAR(20),
-- state VARCHAR(100),
-- street_address VARCHAR(300),
-- postal_code VARCHAR(30),
-- city VARCHAR(100),
-- country VARCHAR(100),
-- latitude DOUBLE,
-- longitude DOUBLE,
-- traffic_source VARCHAR(50),
-- created_at VARCHAR(50)
-- );

-- orders table
-- CREATE TABLE orders (
-- order_id INT PRIMARY KEY,
--   user_id INT,
--   status VARCHAR(30),
--   gender VARCHAR(10),
--   created_at VARCHAR(40),
--   returned_at VARCHAR(40),
--   shipped_at VARCHAR(40),
--   delivered_at VARCHAR(40),
--   num_of_item INT
-- );

-- order_items tables
-- CREATE TABLE order_items (
--   id INT PRIMARY KEY,
--   order_id INT,
--   user_id INT,
--   product_id INT,
--   inventory_item_id INT,
--   status VARCHAR(30),
--   created_at VARCHAR(40),
--   shipped_at VARCHAR(40),
--   delivered_at VARCHAR(40),
--   returned_at VARCHAR(40),
--   sale_price DECIMAL(12,6)
-- );

-- SELECT MIN(created_at), MAX(created_at) FROM order_items;

-- SHOW TABLES;

-- SELECT COUNT(*) FROM users;
-- TRUNCATE TABLE users; 
-- SHOW VARIABLES LIKE 'secure_file_priv'; 
-- TRUNCATE TABLE users;

-- LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/users.csv'
-- INTO TABLE users
-- CHARACTER SET utf8mb4
-- FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"'
-- LINES TERMINATED BY '\n'
-- IGNORE 1 LINES
-- (id, first_name, last_name, email, age, gender, state, street_address,
--  postal_code, city, country, latitude, longitude, traffic_source, @created_at)
-- SET created_at = TRIM(TRAILING '\r' FROM @created_at);

-- TRUNCATE TABLE orders;
-- TRUNCATE TABLE order_items;

-- LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/orders.csv'
-- INTO TABLE orders
-- CHARACTER SET utf8mb4
-- FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"'
-- LINES TERMINATED BY '\n'
-- IGNORE 1 LINES
-- (order_id, user_id, status, gender, @created_at, @returned_at,
--  @shipped_at, @delivered_at, @num_of_item)
-- SET created_at   = NULLIF(@created_at, ''),
--     returned_at  = NULLIF(@returned_at, ''),
--     shipped_at   = NULLIF(@shipped_at, ''),
--     delivered_at = NULLIF(@delivered_at, ''),
--     num_of_item  = NULLIF(TRIM(TRAILING '\r' FROM @num_of_item), '');
-- SELECT COUNT(*) FROM orders;


-- LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/order_items.csv'
-- INTO TABLE order_items
-- CHARACTER SET utf8mb4
-- FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"'
-- LINES TERMINATED BY '\n'
-- IGNORE 1 LINES
-- (id, order_id, user_id, product_id, inventory_item_id, status,
--  @created_at, @shipped_at, @delivered_at, @returned_at, @sale_price)
-- SET created_at   = NULLIF(@created_at, ''),
--     shipped_at   = NULLIF(@shipped_at, ''),
--     delivered_at = NULLIF(@delivered_at, ''),
--     returned_at  = NULLIF(@returned_at, ''),
--     sale_price   = NULLIF(TRIM(TRAILING '\r' FROM @sale_price), '');
-- SELECT COUNT(*) FROM order_items;
-- SELECT COUNT(*) FROM order_items WHERE returned_at IS NULL;
-- SHOW WARNINGS;



-- SELECT 'products' AS table_name, COUNT(*) AS total_rows FROM products
-- UNION ALL
-- SELECT 'users', COUNT(*) FROM users
-- UNION ALL
-- SELECT 'orders', COUNT(*) FROM orders
-- UNION ALL
-- SELECT 'order_items', COUNT(*) FROM order_items;

-- SELECT LENGTH(created_at) AS text_length, COUNT(*) AS total
-- FROM users
-- GROUP BY LENGTH(created_at);

-- SELECT created_at, LEFT(created_at,19) AS CLEANED FROM users
-- WHERE LENGTH(created_at)=32
-- LIMIT 5;

-- UPDATE users
-- SET created_at = LEFT(created_at, 19)
-- WHERE id > 0;
-- SELECT created_at FROM users LIMIT 10;

-- SELECT LENGTH(created_at), COUNT(*)
-- FROM users
-- GROUP BY LENGTH(created_at);

-- ALTER TABLE users
-- MODIFY COLUMN created_at DATETIME;
-- DESCRIBE users;

-- SELECT YEAR(created_at) AS signup_year, COUNT(*) AS new_users FROM users
-- GROUP BY YEAR(created_at)
-- ORDER BY signup_year;

-- UPDATE orders
-- SET created_at   = LEFT(created_at, 19),
--     returned_at  = LEFT(returned_at, 19),
--     shipped_at   = LEFT(shipped_at, 19),
--     delivered_at = LEFT(delivered_at, 19)
-- WHERE order_id > 0;

-- ALTER TABLE orders
-- MODIFY COLUMN created_at DATETIME,
-- MODIFY COLUMN returned_at DATETIME,
-- MODIFY COLUMN shipped_at DATETIME,
-- MODIFY COLUMN delivered_at DATETIME;

-- DESCRIBE orders; 

-- UPDATE order_items
-- SET created_at   = LEFT(created_at, 19),
--     returned_at  = LEFT(returned_at, 19),
--     shipped_at   = LEFT(shipped_at, 19),
--     delivered_at = LEFT(delivered_at, 19)
-- WHERE id > 0;

-- ALTER TABLE orders
-- MODIFY COLUMN created_at DATETIME,
-- MODIFY COLUMN returned_at DATETIME,
-- MODIFY COLUMN shipped_at DATETIME,
-- MODIFY COLUMN delivered_at DATETIME;

-- DESCRIBE order_items; 


-- SELECT YEAR(created_at) AS order_year, COUNT(*) AS total_orders
-- FROM orders
-- GROUP BY YEAR(created_at)
-- ORDER BY order_year;

-- SELECT status,
--        COUNT(*) AS total_orders,
--        ROUND(COUNT(*) * 100 / (SELECT COUNT(*) FROM orders), 2) AS percent
-- FROM orders
-- GROUP BY status
-- ORDER BY total_orders DESC;
-- USE fashion_sql;

-- SELECT
--   CASE
--     WHEN status IN ('Shipped', 'Complete') THEN 'Good'
--     WHEN status IN ('Cancelled', 'Returned') THEN 'Lost'
--     ELSE 'In progress'
--   END AS order_group,
--   COUNT(*) AS total_orders
-- FROM orders
-- GROUP BY order_group;

-- SELECT p.category,
--        COUNT(*) AS items_sold,
--        SUM(CASE WHEN oi.status = 'Returned' THEN 1 ELSE 0 END) AS items_returned,
--        ROUND(SUM(CASE WHEN oi.status = 'Returned' THEN 1 ELSE 0 END) * 100 / COUNT(*), 2) AS return_rate
-- FROM order_items oi
-- JOIN products p ON oi.product_id = p.id
-- GROUP BY p.category
-- ORDER BY return_rate DESC;

-- WITH category_sales AS (
--   SELECT p.department,
--          p.category,
--          COUNT(*) AS items_sold
--   FROM order_items oi
--   JOIN products p ON oi.product_id = p.id
--   GROUP BY p.department, p.category
-- )
-- SELECT department,
--        category,
--        items_sold,
--        RANK() OVER (PARTITION BY department ORDER BY items_sold DESC) AS dept_rank
-- FROM category_sales
-- ORDER BY department, dept_rank;

-- WITH category_sales AS (
--   SELECT p.department,
--          p.category,
--          COUNT(*) AS items_sold
--   FROM order_items oi
--   JOIN products p ON oi.product_id = p.id
--   GROUP BY p.department, p.category
-- ),
-- ranked AS (
--   SELECT department,
--          category,
--          items_sold,
--          RANK() OVER (PARTITION BY department ORDER BY items_sold DESC) AS dept_rank
--   FROM category_sales
-- )
-- SELECT *
-- FROM ranked
-- WHERE dept_rank <= 3
-- ORDER BY department, dept_rank;


-- WITH monthly AS (
--   SELECT DATE_FORMAT(created_at, '%Y-%m') AS month,
--          ROUND(SUM(sale_price), 2) AS revenue
--   FROM order_items
--   WHERE status NOT IN ('Cancelled', 'Returned')
--   GROUP BY DATE_FORMAT(created_at, '%Y-%m')
-- ),
-- with_previous AS (
--   SELECT month,
--          revenue,
--          LAG(revenue) OVER (ORDER BY month) AS previous_month
--   FROM monthly
-- )
-- SELECT month,
--        revenue,
--        previous_month,
--        ROUND((revenue - previous_month) * 100 / previous_month, 2) AS growth_percent
-- FROM with_previous
-- ORDER BY month;
