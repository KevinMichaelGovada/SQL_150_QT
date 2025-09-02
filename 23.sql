-- Q23 : CTS-OB (No solution included)

-- 1. Create Table
drop database tmdb;
create database tmdb;
use tmdb;
CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    product_name VARCHAR(50),
    order_date DATE
);

-- 2. Insert Sample Data
INSERT INTO orders (order_id, customer_id, product_name, order_date) VALUES
(1, 101, 'Laptop', '2024-01-05'),
(2, 101, 'Mouse', '2024-01-06'),
(3, 101, 'Phone Case', '2024-01-07'),
(4, 102, 'Laptop', '2024-01-10'),
(5, 102, 'Mouse', '2024-01-11'),
(6, 103, 'Laptop', '2024-02-02'),
(7, 103, 'Mouse', '2024-02-03'),
(8, 104, 'Laptop', '2024-02-05'),
(9, 104, 'Mouse', '2024-02-06'),
(10, 104, 'Keyboard', '2024-02-07');
/*
-- 3. Expected Output (Sample)
-- Customers who purchased both "Laptop" and "Mouse" 
-- but have NEVER purchased "Phone Case"
-- Also include their count of distinct products purchased

+-------------+------------------------+
| customer_id | distinct_products_cnt  |
+-------------+------------------------+
| 102         | 2                      |
| 103         | 2                      |
| 104         | 3                      |
+-------------+------------------------+

*/
select o.customer_id, count(o.product_name)  as ct
from orders o 
join orders p
on o.order_id = p.order_id
and o.customer_id< p.customer_id
group by customer_id; 

SELECT 
    o1.product_name AS product_1,
    o2.product_name AS product_2,
    COUNT(*) AS frequency
FROM orders o1
JOIN orders o2
    ON o1.order_id = o2.order_id
   AND o1.product_name < o2.product_name   -- ensures product_1 id > product_2 id
GROUP BY o1.product_name, o2.product_name
ORDER BY frequency DESC;

