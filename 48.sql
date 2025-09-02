CREATE TABLE credit_card_transactions (
    amount INT,
    card_type VARCHAR(10),
    city VARCHAR(10),
    gender VARCHAR(1),
    transaction_date DATE,
    transaction_id INT PRIMARY KEY
);

-- Sample rows
INSERT INTO credit_card_transactions 
(amount, card_type, city, gender, transaction_date, transaction_id) VALUES
(5000, 'VISA', 'Delhi',   'M', '2024-07-01', 1),
(3000, 'Master', 'Delhi', 'F', '2024-07-02', 2),
(2000, 'VISA', 'Delhi',   'F', '2024-07-03', 3),
(4000, 'VISA', 'Mumbai',  'M', '2024-07-04', 4),
(2500, 'Amex', 'Mumbai',  'F', '2024-07-05', 5),
(1500, 'VISA', 'Chennai', 'F', '2024-07-06', 6);

/*
city    | total_spend | female_spend | female_contribution
--------+-------------+--------------+---------------------
Chennai | 1500        | 1500         | 100.00
Delhi   | 10000       | 5000         | 50.00
Mumbai  | 6500        | 2500         | 38.46
*/

select city, sum(amount) as total_spend ,
sum(case when gender = 'F'then amount end) as female_spend,
ROUND( (SUM(CASE WHEN gender = 'F' THEN amount END) * 100.0) 
       / SUM(amount), 2) AS female_contribution

from credit_card_transactions 
group by city
order by city;
