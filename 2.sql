CREATE TABLE Products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(20),
    price INT
);
INSERT INTO Products VALUES
(1, 'Pen', 50),
(2, 'Notebook', 120),
(3, 'Bag', 600),
(4, 'Pencil', 20),
(5, 'Shoes', 300),
(6, 'Laptop', 1200);
select * from products;
/*
Category      | Product_Count
-----------------------------
Medium Price  | 2
High Price    | 2
Low Price     | 2
*/

with cte1 as(
select
case when price<100 then 'low'
	when 100 <= price and price <= 500 then 'med'
	when price > 500 then 'high' 
    end as category
from products
)
select category, count(*) as P_count
from cte1
group by category;
