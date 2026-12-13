CREATE DATABASE UniversityDB;

USE UniversityDB;

SHOW DATABASES;

CREATE TABLE Departments (
    DepartmentID INT PRIMARY KEY,
    DepartmentName VARCHAR(100) NOT NULL
);

CREATE TABLE Students (
    StudentID INT PRIMARY KEY,
    FirstName VARCHAR(50) NOT NULL,
    LastName VARCHAR(50) NOT NULL,
    Email VARCHAR(100) UNIQUE,
    BirthDate DATE,
    EnrollmentDate DATE
);

CREATE TABLE Courses (
    CourseID INT PRIMARY KEY,
    CourseName VARCHAR(100) NOT NULL,
    DepartmentID INT,
    Credits INT,
    FOREIGN KEY (DepartmentID) REFERENCES Departments(DepartmentID)
);


CREATE TABLE Instructors (
    InstructorID INT PRIMARY KEY,
    FirstName VARCHAR(50) NOT NULL,
    LastName VARCHAR(50) NOT NULL,
    Email VARCHAR(100) UNIQUE,
    DepartmentID INT,
    Salary DECIMAL(10, 2),
    FOREIGN KEY (DepartmentID) REFERENCES Departments(DepartmentID)
);

CREATE TABLE Enrollments (
    EnrollmentID INT PRIMARY KEY,
    StudentID INT NOT NULL,
    CourseID INT NOT NULL,
    EnrollmentDate DATE,
    FOREIGN KEY (StudentID) REFERENCES Students(StudentID),
    FOREIGN KEY (CourseID) REFERENCES Courses(CourseID),
    UNIQUE (StudentID, CourseID)
);



INSERT INTO Departments VALUES
(1, 'Computer Science'),
(2, 'Mathematics');


INSERT INTO Students VALUES
(1,  'John',   'Doe',    'john.doe@email.com',     '2000-01-15', '2022-08-01'),
(2,  'Jane',   'Smith',  'jane.smith@email.com',   '1999-05-25', '2021-08-01'),
(3,  'Rahul',  'Sharma', 'rahul.sharma@email.com', '2001-03-10', '2023-08-01'),
(4,  'Priya',  'Verma',  'priya.verma@email.com',  '2000-07-21', '2023-08-01'),
(5,  'Amit',   'Patel',  'amit.patel@email.com',   '2002-11-05', '2024-08-01'),
(6,  'Neha',   'Gupta',  'neha.gupta@email.com',   '2001-09-17', '2020-08-01'),
(7,  'Rohan',  'Mehta',  'rohan.mehta@email.com',  '2000-12-30', '2023-01-15'),
(8,  'Sneha',  'Iyer',   'sneha.iyer@email.com',   '2002-02-14', '2024-01-10'),
(9,  'Karan',  'Singh',  'karan.singh@email.com',  '1998-06-08', '2019-08-01'),
(10, 'Anita',  'Rao',    'anita.rao@email.com',    '2001-04-27', '2022-08-01'),
(11, 'Vikram', 'Joshi',  'vikram.joshi@email.com', '2003-08-19', '2025-01-05'),
(12, 'Pooja',  'Nair',   'pooja.nair@email.com',   '2002-10-03', '2023-08-01'),
(13, 'Arjun',  'Das',    'arjun.das@email.com',    '2003-01-25', '2024-08-01'); 

INSERT INTO Courses VALUES
(101, 'Introduction to SQL', 1, 3),
(102, 'Data Structures',     2, 4),
(103, 'Calculus',            2, 4),
(104, 'Database Systems',    1, 3),
(105, 'Linear Algebra',      2, 3),
(106, 'Statistics',          2, 3);

INSERT INTO Instructors VALUES
(1, 'Alice',  'Johnson', 'alice.johnson@univ.com', 1, 90000.00),
(2, 'Robert', 'Brown',   'robert.brown@univ.com',  2, 75000.00),
(3, 'Sunita', 'Kapoor',  'sunita.kapoor@univ.com', 1, 85000.00),
(4, 'David',  'Miller',  'david.miller@univ.com',  2, 70000.00);

INSERT INTO Enrollments VALUES
-- Introduction to SQL (101): 11 students
(1,  1,  101, '2022-08-01'),
(3,  3,  101, '2023-08-01'),
(4,  4,  101, '2023-08-01'),
(5,  5,  101, '2024-08-01'),
(6,  6,  101, '2020-08-01'),
(7,  7,  101, '2023-01-15'),
(8,  8,  101, '2024-01-10'),
(9,  9,  101, '2019-08-01'),
(10, 10, 101, '2022-08-01'),
(11, 11, 101, '2025-01-05'),
(12, 12, 101, '2023-08-01'),

(2,  2,  102, '2021-08-01'),
(13, 1,  102, '2022-08-01'),
(14, 3,  102, '2023-08-01'),
(15, 4,  102, '2023-08-01'),
(16, 5,  102, '2024-08-01'),
(17, 6,  102, '2020-08-01'),

(18, 7,  103, '2023-01-15'),
(19, 8,  103, '2024-01-10'),
(20, 9,  104, '2019-08-01'),
(21, 10, 105, '2022-08-01');


INSERT INTO Departments VALUES (3, 'Physics');                         -- CREATE
SELECT * FROM Departments;                                             -- READ
UPDATE Departments SET DepartmentName = 'Applied Physics'
WHERE DepartmentID = 3;                                                -- UPDATE
DELETE FROM Departments WHERE DepartmentID = 3;                        -- DELETE


INSERT INTO Students VALUES
(99, 'Test', 'Student', 'test.student@email.com', '2001-01-01', '2024-08-01');
SELECT * FROM Students;
UPDATE Students SET Email = 'test.updated@email.com' WHERE StudentID = 99;
DELETE FROM Students WHERE StudentID = 99;


INSERT INTO Courses VALUES (199, 'Test Course', 1, 2);
SELECT * FROM Courses;
UPDATE Courses SET Credits = 4 WHERE CourseID = 199;
DELETE FROM Courses WHERE CourseID = 199;


INSERT INTO Instructors VALUES
(99, 'Test', 'Instructor', 'test.instructor@univ.com', 1, 60000.00);
SELECT * FROM Instructors;
UPDATE Instructors SET Salary = 65000.00 WHERE InstructorID = 99;
DELETE FROM Instructors WHERE InstructorID = 99;


INSERT INTO Enrollments VALUES (99, 13, 103, CURDATE());
SELECT * FROM Enrollments;
UPDATE Enrollments SET CourseID = 104 WHERE EnrollmentID = 99;
DELETE FROM Enrollments WHERE EnrollmentID = 99;


SELECT *
FROM Students
WHERE YEAR(EnrollmentDate) > 2022;


SELECT c.CourseID, c.CourseName, c.Credits
FROM Courses c
JOIN Departments d ON c.DepartmentID = d.DepartmentID
WHERE d.DepartmentName = 'Mathematics'
LIMIT 5;


SELECT c.CourseID, c.CourseName, COUNT(e.StudentID) AS StudentCount
FROM Courses c
JOIN Enrollments e ON c.CourseID = e.CourseID
GROUP BY c.CourseID, c.CourseName
HAVING COUNT(e.StudentID) > 5;


SELECT s.StudentID, s.FirstName, s.LastName
FROM Students s
WHERE s.StudentID IN (
        SELECT e.StudentID
        FROM Enrollments e
        JOIN Courses c ON e.CourseID = c.CourseID
        WHERE c.CourseName = 'Introduction to SQL')
  AND s.StudentID IN (
        SELECT e.StudentID
        FROM Enrollments e
        JOIN Courses c ON e.CourseID = c.CourseID
        WHERE c.CourseName = 'Data Structures');


SELECT DISTINCT s.StudentID, s.FirstName, s.LastName
FROM Students s
JOIN Enrollments e ON s.StudentID = e.StudentID
JOIN Courses c ON e.CourseID = c.CourseID
WHERE c.CourseName IN ('Introduction to SQL', 'Data Structures');


SELECT AVG(Credits) AS AverageCredits
FROM Courses;


SELECT MAX(i.Salary) AS MaxSalary
FROM Instructors i
JOIN Departments d ON i.DepartmentID = d.DepartmentID
WHERE d.DepartmentName = 'Computer Science';


SELECT d.DepartmentID, d.DepartmentName,
       COUNT(DISTINCT e.StudentID) AS StudentCount
FROM Departments d
LEFT JOIN Courses c ON d.DepartmentID = c.DepartmentID
LEFT JOIN Enrollments e ON c.CourseID = e.CourseID
GROUP BY d.DepartmentID, d.DepartmentName;


SELECT s.StudentID, s.FirstName, s.LastName,
       c.CourseID, c.CourseName
FROM Students s
INNER JOIN Enrollments e ON s.StudentID = e.StudentID
INNER JOIN Courses c ON e.CourseID = c.CourseID;


SELECT s.StudentID, s.FirstName, s.LastName,
       c.CourseID, c.CourseName
FROM Students s
LEFT JOIN Enrollments e ON s.StudentID = e.StudentID
LEFT JOIN Courses c ON e.CourseID = c.CourseID;


SELECT DISTINCT s.StudentID, s.FirstName, s.LastName
FROM Students s
JOIN Enrollments e ON s.StudentID = e.StudentID
WHERE e.CourseID IN (
    SELECT CourseID
    FROM Enrollments
    GROUP BY CourseID
    HAVING COUNT(StudentID) > 10
);


SELECT StudentID, FirstName, LastName, EnrollmentDate,
       YEAR(EnrollmentDate) AS EnrollmentYear
FROM Students;


SELECT InstructorID,
       CONCAT(FirstName, ' ', LastName) AS InstructorFullName
FROM Instructors;


SELECT EnrollmentDate,
       COUNT(*) AS StudentsEnrolled,
       SUM(COUNT(*)) OVER (ORDER BY EnrollmentDate) AS RunningTotal
FROM Enrollments
GROUP BY EnrollmentDate
ORDER BY EnrollmentDate;


SELECT StudentID, FirstName, LastName, EnrollmentDate,
       CASE
           WHEN EnrollmentDate < DATE_SUB(CURDATE(), INTERVAL 4 YEAR)
               THEN 'Senior'
           ELSE 'Junior'
       END AS StudentLevel
FROM Students;