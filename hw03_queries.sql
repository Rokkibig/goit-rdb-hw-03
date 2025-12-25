-- DZ-3 (DQL). Database:
USE goit_rdb_hw_03;

-- Task 1a: select all columns from products
SELECT *
FROM products;

-- Task 1b: select only name, phone from shippers
SELECT name, phone
FROM shippers;

-- Task 2: avg, max, min of price in products
SELECT
  AVG(price) AS avg_price,
  MAX(price) AS max_price,
  MIN(price) AS min_price
FROM products;

-- Task 3: unique category_id + price, order by price DESC, only 10 rows
SELECT DISTINCT category_id, price
FROM products
ORDER BY price DESC
LIMIT 10;

-- Task 4: count products with price between 20 and 100
SELECT COUNT(*) AS products_count
FROM products
WHERE price BETWEEN 20 AND 100;

-- Task 5: count products + average price per supplier_id
SELECT
  supplier_id,
  COUNT(*) AS products_count,
  AVG(price) AS avg_price
FROM products
GROUP BY supplier_id
ORDER BY supplier_id;
