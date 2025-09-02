CREATE TABLE employee (
    emp_id INT PRIMARY KEY,
    salary INT,
    department VARCHAR(15)
);

-- Insert sample rows
INSERT INTO employee (emp_id, salary, department) VALUES
(1, 5000, 'HR'),
(2, 7000, 'HR'),
(3, 8000, 'IT'),
(4, 6000, 'IT'),
(5, 9000, 'Finance'),
(6, 4000, 'Finance');
/*
emp_id | salary | department
-------+--------+-----------
2      | 7000   | HR
3      | 8000   | IT
5      | 9000   | Finance

*/

select e.emp_id, e.salary, e.department
from employee e
where salary>(
	select avg(salary) from employee p
    where e.department<> p.department
);
