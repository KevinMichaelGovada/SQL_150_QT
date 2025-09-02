+--------------+---------------+
| COLUMN_NAME  | DATA_TYPE     |
+--------------+---------------+
| order_id     | int           |
| customer_id  | int           |
| order_amount | decimal(10,2) |
| order_date   | date          |
+--------------+---------------+
;
drop table orders;
CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    order_amount DECIMAL(10,2),
    order_date DATE
);

-- Sample rows
INSERT INTO orders (order_id, customer_id, order_amount, order_date) VALUES
(1, 101, 200.00, '2024-07-01'), -- Monday (weekday)
(2, 101, 220.00, '2024-07-02'), -- Tuesday
(3, 101, 180.00, '2024-07-06'), -- Saturday (weekend)
(4, 101, 250.00, '2024-07-07'), -- Sunday
(5, 101, 300.00, '2024-07-13'), -- Saturday
(6, 102, 400.00, '2024-07-01'), -- Weekday
(7, 102, 380.00, '2024-07-06'), -- Weekend
(8, 102, 390.00, '2024-07-07'), -- Weekend
(9, 103, 150.00, '2024-07-02'), -- Weekday
(10, 103, 190.00, '2024-07-03'); -- Weekday

/*
customer_id | avg_weekend_amount | avg_weekday_amount | pct_difference
------------+--------------------+--------------------+----------------
101         | 243.33             | 210.00             | 15.9
102         | 385.00             | 400.00             | -3.7
*/

select customer_id
from orders
group by customer_id;
-- having ct > 3;


with weekday as(
	select customer_id, round(avg(order_amount),2) as wkdyamt
    from orders
    where dayofweek(order_date) >=2 and dayofweek(order_date)<=6
    group by customer_id
    having (count(order_id)>=3)
)
select * from weekday;

with weekends as (
	select customer_id, round(avg(order_amount),2) as wkndamt-- , order_id
    from orders
    where dayofweek(order_date) =1 or dayofweek(order_date)=7
    group by customer_id -- ,order_id
    having (count(order_id)>=3)
)
select * from weekends;


-- my approach GPT full form

WITH weekday AS (
    SELECT customer_id, 
           ROUND(AVG(order_amount),2) AS wkdyamt,
           COUNT(order_id) AS weekday_orders
    FROM orders
    WHERE DAYOFWEEK(order_date) BETWEEN 2 AND 6
    GROUP BY customer_id
    HAVING COUNT(order_id) >= 3
),
weekends AS (
    SELECT customer_id, 
           ROUND(AVG(order_amount),2) AS wkndamt,
           COUNT(order_id) AS weekend_orders
    FROM orders
    WHERE DAYOFWEEK(order_date) IN (1,7)
    GROUP BY customer_id
    HAVING COUNT(order_id) >= 3
)
SELECT 
    w.customer_id,
    wknd.wkndamt,
    w.wkdyamt,
    ROUND(((wknd.wkndamt - w.wkdyamt)/w.wkdyamt)*100,2) AS pct_difference
FROM weekday w
JOIN weekends wknd ON w.customer_id = wknd.customer_id
WHERE ((wknd.wkndamt - w.wkdyamt)/w.wkdyamt)*100 >= 20
ORDER BY pct_difference DESC;


select 
	customer_id, round(avg(order_amount),2) as wkdyamt
    case
		when dayofweek(order_date) =1 or dayofweek(order_date)=7 then  