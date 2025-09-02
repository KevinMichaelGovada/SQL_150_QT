CREATE TABLE Students (
    class_id INT,
    student_id INT PRIMARY KEY,
    student_name VARCHAR(20)
);

CREATE TABLE Grades (
    student_id INT,
    subject VARCHAR(20),
    grade INT
);

-- Sample rows
INSERT INTO Students (class_id, student_id, student_name) VALUES
(1, 101, 'Alice'),
(1, 102, 'Bob'),
(1, 103, 'Carol'),
(1, 104, 'David');

INSERT INTO Grades (student_id, subject, grade) VALUES
(101, 'Math', 80),
(102, 'Math', 60),
(103, 'Math', 90),
(104, 'Math', 70);

/*
student_name | grade
-------------+------
Carol        | 90
Alice        | 80
*/

select s.student_id, g.grade
from  students s
JOIN grades g ON s.student_id = g.student_id
group by s.student_id
having g.grade > (select avg(s1.grade) from grades s1)
order by grade desc;


SET sql_mode=(SELECT REPLACE(@@sql_mode,'ONLY_FULL_GROUP_BY',''));