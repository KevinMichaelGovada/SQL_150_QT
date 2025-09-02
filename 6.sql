CREATE TABLE electricity_bill (
    bill_id INT PRIMARY KEY,
    household_id INT,
    billing_period VARCHAR(7),   -- Format: 'YYYY-MM'
    consumption_kwh DECIMAL(10,2),
    total_cost DECIMAL(10,2)
);
INSERT INTO electricity_bill VALUES
(1, 101, '2023-01', 120.50, 18.75),
(2, 101, '2023-02', 150.00, 22.50),
(3, 101, '2024-01', 200.00, 30.00),
(4, 102, '2023-03', 180.00, 27.00),
(5, 102, '2023-04', 170.00, 25.50),
(6, 102, '2024-02', 210.00, 31.50),
(7, 103, '2024-01', 300.00, 45.00),
(8, 103, '2024-03', 280.00, 42.00);
/*
household_id | year | total_consumption | total_cost | avg_monthly_consumption
-----------------------------------------------------------------------------
101          | 2023 | 270.50            | 41.25      | 135.25
101          | 2024 | 200.00            | 30.00      | 200.00
102          | 2023 | 350.00            | 52.50      | 175.00
102          | 2024 | 210.00            | 31.50      | 210.00
103          | 2024 | 580.00            | 87.00      | 290.00
*/

select 
	household_id,
    sum(consumption_kwh) as ele_cmp,
	substring(billing_period, 1,4) as wyear,
    round(sum(total_cost),2) as total_cost,
    round(avg(consumption_kwh),2) as avg_consp
from 
	electricity_bill
group by 
	household_id, wyear
order by household_id, wyear;

