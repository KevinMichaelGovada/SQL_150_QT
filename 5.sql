CREATE TABLE transactions (
    txn_id INT PRIMARY KEY,
    customer_id INT,
    amount INT,
    status VARCHAR(10)   -- 'PAID' or 'DEFAULT'
);
