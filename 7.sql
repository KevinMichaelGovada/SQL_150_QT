CREATE TABLE listings (
    host_id INT,
    listing_id INT PRIMARY KEY,
    minimum_nights INT,
    neighborhood VARCHAR(20),
    price DECIMAL(10,2),
    room_type VARCHAR(20)
);

CREATE TABLE reviews (
    review_id INT PRIMARY KEY,
    listing_id INT,
    rating INT,
    review_date DATE
);

-- Sample rows
INSERT INTO listings VALUES
(1, 101, 2, 'Beach', 150.00, 'Entire Home'),
(1, 102, 3, 'City',  200.00, 'Private Room'),
(2, 201, 1, 'City',  100.00, 'Entire Home'),
(3, 301, 2, 'Village', 80.00, 'Shared Room'),
(3, 302, 5, 'Village', 120.00, 'Entire Home');

INSERT INTO reviews VALUES
(1, 101, 5, '2024-07-01'),
(2, 101, 4, '2024-07-02'),
(3, 102, 5, '2024-07-03'),
(4, 201, 3, '2024-07-04'),
(5, 301, 4, '2024-07-05'),
(6, 302, 5, '2024-07-06');

select * from listings;
select * from reviews;


/*host_id | avg_rating
--------+-----------
1       | 4.67
3       | 4.50
*/


-- mine
with cte1 as (
	select host_id,round(avg(r.rating),2)
    from listings 
    join reviews r
    using (LISTING_Id)
    group by host_id-- , listing_id
   having count(listing_id)>=2
)
select * from cte1;

-- gpt
select host_id,round(avg(r.rating),2)
    from listings 
    join reviews r
    using (LISTING_Id)
    group by host_id-- , listing_id
   having count(distinct listing_id)>=2;
