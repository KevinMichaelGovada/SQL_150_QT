-- hard 49
/*  Got it 👍 — here are **step-by-step hints** for solving this “days to reach 1500 spend per city” using the **window function approach** (first approach). No final SQL code, just the reasoning path:

---

### 🔹 Step 1: Get cumulative spend per city

* Use a window function:

  ```sql
  SUM(amount) OVER (PARTITION BY city ORDER BY transaction_date ROWS UNBOUNDED PRECEDING)
  ```
* This will give you the **running total spend** for each city across dates.

---

### 🔹 Step 2: Find the first date each city crosses 1500

* After calculating cumulative spend, filter rows where `cumulative_spend >= 1500`.
* For each city, take the **MIN(transaction\_date)** from those rows.
* That gives you the **date\_of\_1500\_spend**.

---

### 🔹 Step 3: Find the first transaction date per city

* Simple aggregate: `MIN(transaction_date)` grouped by `city`.
* This gives you the **first\_transaction\_date**.

---

### 🔹 Step 4: Join the two results

* Join the table of **first\_transaction\_date** with the table of **date\_of\_1500\_spend** (both by `city`).
* Now you have both key dates in one row per city.

---

### 🔹 Step 5: Calculate # of days

* Use `DATEDIFF(date_of_1500_spend, first_transaction_date)` to get the number of days.

---

### 🔹 Step 6: Final output

* Select:

  * `city`
  * `first_transaction_date`
  * `date_of_1500_spend`
  * `#_of_days`
* Sort by `city ASC`.

---

✅ **Key trick**: The window function (`SUM OVER`) lets you build cumulative totals without self-joins. The rest is about picking the *first crossing point*.

---

Do you want me to sketch a **pseudo-SQL (skeleton code)** with placeholders (but not the full solution), so you can try filling it in yourself?
 
 
 WITH city_spends AS (
    SELECT 
        city,
        transaction_date,
        SUM(amount) OVER (PARTITION BY city ORDER BY transaction_date) AS cumulative_spend,
        MIN(transaction_date) OVER (PARTITION BY city) AS first_txn_date
    FROM credit_card_transactions
),
threshold AS (
    SELECT 
        city,
        first_txn_date,
        MIN(transaction_date) AS date_of_1500
    FROM city_spends
    WHERE cumulative_spend >= 1500
    GROUP BY city, first_txn_date
)
SELECT 
    t.city,
    t.first_txn_date,
    t.date_of_1500,
    DATEDIFF(t.date_of_1500, t.first_txn_date) AS days_to_1500
FROM threshold t
ORDER BY t.city;

 */
drop table credit_card_transactions;
CREATE TABLE credit_card_transactions (
    transaction_id INT PRIMARY KEY,
    transaction_date DATE,
    amount INT,
    card_type VARCHAR(12),
    city VARCHAR(20),
    gender VARCHAR(1)
);


/*

city    | first_transaction_date | date_of_1500_spend | #_of_days
--------+------------------------+--------------------+----------
Chennai | 2024-07-01             | 2024-07-02         | 1
Delhi   | 2024-07-01             | 2024-07-03         | 2
Mumbai  | 2024-07-01             | 2024-07-05         | 4

*/

-- Sample rows
INSERT INTO credit_card_transactions 
(transaction_id, transaction_date, amount, card_type, city, gender) VALUES
(1, '2024-07-01', 500, 'VISA',   'Delhi',   'M'),
(2, '2024-07-02', 300, 'Master', 'Delhi',   'F'),
(3, '2024-07-03', 700, 'VISA',   'Delhi',   'F'),
(4, '2024-07-01', 1000, 'Amex',  'Mumbai',  'M'),
(5, '2024-07-05', 600, 'VISA',   'Mumbai',  'F'),
(6, '2024-07-01', 800, 'VISA',   'Chennai', 'F'),
(7, '2024-07-02', 900, 'Master', 'Chennai', 'M');
with cte1 as (
select city, transaction_date,
	sum(amount) over(partition by city order by transaction_date) as cumilative_sum,
    min(transcation_date) over(partition by city) as min_date
from credit_card_transactions
)

select 
	city,
    min(transaction_date) as first_transaction_date,
    case when cumilative_sum >= 1500 then transaction_date end as date_of_1500_spend,
    datediff(date_of_1500_spend,first_transaction_date) as data_diff
from cte1
where cumilative_sum>= 1500
group by city;



-- ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
with cte1 as(
SELECT 
        city,
        transaction_date,
        SUM(amount) OVER (PARTITION BY city ORDER BY transaction_date) AS cumulative_spend,
        MIN(transaction_date) OVER (PARTITION BY city) AS first_txn_date
    FROM credit_card_transactions
)


SELECT 
        city,
        first_txn_date,
        MIN(transaction_date) AS date_of_1500,
            DATEDIFF(t.date_of_1500, t.first_txn_date) AS days_to_1500
    FROM city_spends
    WHERE cumulative_spend >= 1500
    GROUP BY city, first_txn_date


select 

	city,
	-- transaction_date,
    min(first_txn_date) AS first_date,
    DATEDIFF(first_txn_date, max(transaction_date)) as date_diff
    from cte1
    where cumulative_spend>= 1500
    group by city;