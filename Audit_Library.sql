-- Books Table
CREATE TABLE Books (
Book_Id INTEGER PRIMARY KEY AUTOINCREMENT,
Title TEXT NOT NULL,
Author TEXT,
Category TEXT,
Total_Copies INTEGER DEFAULT 1
);

-- Students Table
CREATE TABLE Students (
Student_Id INTEGER PRIMARY KEY AUTOINCREMENT,
Name TEXT NOT NULL,
  Email TEXT UNIQUE,
Join_Date DATE
);

-- Issued Books Table
CREATE TABLE IssuedBooks (
Issue_Id INTEGER PRIMARY KEY AUTOINCREMENT,
Student_Id INTEGER,
Book_Id INTEGER,
  Issue_Date DATE NOT NULL,
 Return_Date DATE,
    
FOREIGN KEY (Student_Id) REFERENCES Students(Student_Id) ON DELETE CASCADE,
FOREIGN KEY (Book_Id) REFERENCES Books(Book_Id) ON DELETE CASCADE
);

-- Data Entry
INSERT INTO Books (Title, Author, Category, Total_Copies) VALUES
('The Guide','R. K. Narayan','Fiction',5),
('The Discovery of India','Jawaharlal Nehru', 'History',4),
('Quantum Theory','Max Planck','Science',3),
('Quantitative Aptitude','R. S. Aggarwal','Education',6);

INSERT INTO Students (Name, Email, Join_Date) VALUES
('Arpit Mishra', 'arpit@gmail.com','2024-01-10'),
('Arif','arif@gmail.com','2023-05-15'),
('Rishabh','rishabh@gmail.com','2020-08-20'),
('Naman','naman@gmail.com','2022-02-11');

INSERT INTO IssuedBooks (Student_Id, Book_Id, Issue_Date, Return_Date) VALUES
(1,1,DATE('now','-20 days'), NULL),        -- overdue
(2,2,DATE('now','-5 days'), NULL),         -- not overdue
(3,3,DATE('now','-40 days'), '2024-03-01'),-- returned
(4,4,DATE('now','-1200 days'), NULL);      -- very old issue

--OverDue Books > 14
SELECT 
s.Student_Id,
s.Name AS Student_Name,
b.Title AS Book_Title,
ib.Issue_Date,
DATE('now') AS Current_Date
FROM IssuedBooks ib
JOIN Students s ON ib.Student_Id=s.Student_Id
JOIN Books b ON ib.Book_Id=b.Book_Id
WHERE  ib.Return_Date IS NULL
AND ib.Issue_Date <DATE('now','-14 days');

--Most Borrowed Category
SELECT 
b.Category,
COUNT(*) AS Total_Borrows
FROM IssuedBooks ib
JOIN Books b ON ib.Book_Id=b.Book_Id
GROUP BY b.Category
ORDER BY Total_Borrows DESC;

--Inactive Students
SELECT 
s.Student_Id,
s.Name,
MAX(ib.Issue_Date) AS Last_Borrow_Date
FROM Students s
LEFT JOIN IssuedBooks ib ON s.Student_Id=ib.Student_Id
GROUP BY s.Student_Id
HAVING Last_Borrow_Date IS NULL 
OR Last_Borrow_Date < DATE('now','-3 years');

-- Delete Inactive Students
DELETE FROM Students
WHERE Student_Id IN (
SELECT Student_Id FROM (
SELECT s.Student_Id
FROM Students s
LEFT JOIN IssuedBooks ib ON s.Student_Id=ib.Student_Id
GROUP BY s.Student_Id
HAVING MAX(ib.Issue_Date) IS NULL 
OR MAX(ib.Issue_Date)<DATE('now','-3 years')
    )
);
SELECT * FROM Students;