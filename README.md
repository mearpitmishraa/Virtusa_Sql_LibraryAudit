Introduction-
This project is a simple Library Audit using SQL. It manages books, students, and issued records, and helps in tracking overdue books, popular categories, and inactive students.

Working Mechanism-
The database consists of three tables: Books, Students, and IssuedBooks.
Books table stores book details and number of copies.
Students table keeps student information.
IssuedBooks table tracks which student  issued which books along with issue and return dates.

Using SQL queries, the system checks overdue book, finds most borrow categories, and identifies inactive students. It can also delete inactive users automatically.

Important Code Explanation-
CREATE TABLE is used to define structure for Books, Students, and IssuedBooks.
FOREIGN KEY connects IssuedBooks with Students and Books.
INSERT INTO is used to add sample data.
JOIN is used to combine data from multiple tables.
DATE('now') helps in comparing dates for overdue and inactivity checks.
GROUP BY + COUNT is used to find most borrowed categories.
DELETE query removes inactive students.

Logic Used-
Overdue books → Issue date older than 14 days and not returned
Most borrowed category → Count number of issued books per category
Inactive students → No activity or last issue older than 3 years
Data linking → Using foreign keys and joins

Output-
List of overdue books with student and book details
Most borrowed book category
List of inactive students
Updated student table after removing inactive users
