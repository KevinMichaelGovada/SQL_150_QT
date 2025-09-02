CREATE TABLE Employees (
    EmployeeID INT PRIMARY KEY,
    Name VARCHAR(20),
    JoinDate DATE,
    JobTitle VARCHAR(20)
);

-- Sample rows
INSERT INTO Employees (EmployeeID, Name, JoinDate, JobTitle) VALUES
(1, 'Alice',  '2024-01-01', 'Software Engineer'),
(2, 'Bob',    '2024-01-05', 'Data Scientist'),
(3, 'Carol',  '2024-01-10', 'Software Developer'),
(4, 'David',  '2024-01-12', 'Product Managers'),
(5, 'Eve',    '2024-01-15', 'Data Analyst');

/*
Software_Engineers | Data_Professionals | Managers
-------------------+--------------------+---------
2                  | 2                  | 1
*/

select 
sum(case when  JobTitle like '%Software%' then 1 end) as Software,
sum(case when  JobTitle like'%Data%' then 1 end) as Data_PRofessionals,
sum(case when  JobTitle like '%Manager%' then 1 end) as MANAGERS
from employees;
