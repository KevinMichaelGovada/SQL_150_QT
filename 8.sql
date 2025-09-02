CREATE TABLE Books (
    BookID INT PRIMARY KEY,
    BookName VARCHAR(30),
    Genre VARCHAR(20)
);

CREATE TABLE Borrowers (
    BorrowerID INT PRIMARY KEY,
    BorrowerName VARCHAR(10),
    BookID INT
);

-- Sample rows
INSERT INTO Books (BookID, BookName, Genre) VALUES
(1, 'Algorithms', 'CS'),
(2, 'Data Structures', 'CS'),
(3, 'Hamlet', 'Literature'),
(4, 'Othello', 'Literature');

INSERT INTO Borrowers (BorrowerID, BorrowerName, BookID) VALUES
(101, 'Alice', 2),
(102, 'Bob', 1),
(103, 'Alice', 3),
(104, 'Charlie', 4),
(105, 'Alice', 1),
(106, 'Bob', 3);

-- GROUP_CONCAT(employee_name ORDER BY employee_name SEPARATOR ', ')
/*
BorrowerName | BorrowedBooks
-------------+------------------------------
Alice        | Algorithms, Data Structures, Hamlet
Bob          | Algorithms, Hamlet
Charlie      | Othello

*/


select
	bw.BorrowerName, group_concat(b.Bookname order by b.bookname separator ',' ) as books
from books b
join borrowers bw
using(BookID)
group by bw.BorrowerName
order by bw.BorrowerName;

	