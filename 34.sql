drop table employee;
CREATE TABLE employee (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(10),
    joining_date DATE,
    salary INT,
    manager_id INT
);

-- Sample rows
INSERT INTO employee (emp_id, emp_name, joining_date, salary, manager_id) VALUES
(1, 'Alice',  '2020-01-01', 50000, NULL),
(2, 'Bob',    '2020-06-01', 45000, 1),
(3, 'Carol',  '2021-01-01', 60000, 1),
(4, 'David',  '2021-05-01', 55000, 2),
(5, 'Eve',    '2022-03-01', 70000, 3);


/*
emp_name | emp_salary | emp_joining | mgr_salary | mgr_joining
---------+------------+-------------+------------+-------------
Carol    | 60000      | 2021-01-01  | 50000      | 2020-01-01
Eve      | 70000      | 2022-03-01  | 60000      | 2021-01-01
*/


select e.emp_name, e.salary as emp_salary, e.joining_date, m.salary as manager_sal, m.joining_date
from employee e
join employee m
on e.manager_id= m.emp_id and e.joining_date > m.joining_date
where e.salary> m.salary;
