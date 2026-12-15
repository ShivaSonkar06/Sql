<div align="center">

<img src="assets/banner.svg" width="100%" alt="UniversityDB banner">

![MySQL](https://img.shields.io/badge/MYSQL-8.0+-00f5ff?style=for-the-badge&logo=mysql&logoColor=white&labelColor=080c18)
![SQL](https://img.shields.io/badge/SQL-ADVANCED-7b5cff?style=for-the-badge&labelColor=080c18)
![CRUD](https://img.shields.io/badge/CRUD-5_TABLES-ff2bd6?style=for-the-badge&labelColor=080c18)
![Status](https://img.shields.io/badge/STATUS-ONLINE-39ff14?style=for-the-badge&labelColor=080c18)

<img src="assets/stats.svg" width="100%" alt="Project stats">

</div>

<img src="assets/divider.svg" width="100%" alt="">

## 🧭 Control Panel

| 🛰️ Module | 📡 Jump to |
|---|---|
| 🧩 Architecture | [System design](#-architecture) |
| 🖥️ Boot sequence | [How to run](#️-boot-sequence) |
| 🧰 Query lab | [All SQL modules](#-query-lab) |
| 📊 Analytics | [Charts and results](#-analytics) |
| 📸 Screenshots | [Output gallery](#-screenshots) |
| 🔮 Roadmap | [Future upgrades](#-roadmap) |

<img src="assets/divider.svg" width="100%" alt="">

## 🧩 Architecture

<div align="center"><img src="assets/flow.svg" width="100%" alt="Animated data flow between tables"></div>

<details>
<summary>📐 <b>Open the full ER diagram</b></summary>

```mermaid
erDiagram
    Departments ||--o{ Courses : offers
    Departments ||--o{ Instructors : employs
    Students ||--o{ Enrollments : makes
    Courses ||--o{ Enrollments : receives
    Departments {
        int DepartmentID PK
        varchar DepartmentName
    }
    Students {
        int StudentID PK
        varchar FirstName
        varchar LastName
        varchar Email UK
        date BirthDate
        date EnrollmentDate
    }
    Courses {
        int CourseID PK
        varchar CourseName
        int DepartmentID FK
        int Credits
    }
    Instructors {
        int InstructorID PK
        varchar FirstName
        varchar LastName
        varchar Email UK
        int DepartmentID FK
        decimal Salary
    }
    Enrollments {
        int EnrollmentID PK
        int StudentID FK
        int CourseID FK
        date EnrollmentDate
    }
```
</details>

### 🛡️ Integrity Shields

| 🔰 Shield | ⚙️ Mechanism |
|---|---|
| Unique records | `PRIMARY KEY` on all 5 tables |
| Valid links | 4 `FOREIGN KEY` constraints |
| No duplicate emails | `UNIQUE` on student and instructor email |
| No double enrollment | `UNIQUE (StudentID, CourseID)` |

<img src="assets/divider.svg" width="100%" alt="">

## 🖥️ Boot Sequence

```bash
# 1. Launch MySQL and run the script
mysql -u root -p < Final_pr_1.sql

# 2. Or in MySQL Workbench: open Final_pr_1.sql and press Execute
```

> ⚠️ **Re-running?** Execute `DROP DATABASE IF EXISTS UniversityDB;` first. This deletes the existing database and its data.

<img src="assets/divider.svg" width="100%" alt="">

## 🧰 Query Lab

| 🧪 Module | 🔧 Techniques | 🎯 Mission |
|---|---|---|
| 🔄 CRUD | `INSERT` `SELECT` `UPDATE` `DELETE` | Manage all 5 tables |
| 🔍 Filters | `WHERE` `YEAR()` `LIMIT` | Recent students, Mathematics courses |
| 📊 Aggregates | `COUNT` `AVG` `MAX` `HAVING` | Popular courses, salary peak |
| 🧠 Subqueries | `IN` | Students matching course conditions |
| 🔗 Joins | `INNER` `LEFT` | Student to course mapping |
| 🪟 Window | `SUM() OVER` | Cumulative enrollments |
| 🔀 Logic | `CASE` `DATE_SUB` | Senior or Junior level |

<details>
<summary>🤝 <b>Students in both SQL and Data Structures</b></summary>

```sql
SELECT s.StudentID, s.FirstName, s.LastName
FROM Students s
WHERE s.StudentID IN (
        SELECT e.StudentID FROM Enrollments e
        JOIN Courses c ON e.CourseID = c.CourseID
        WHERE c.CourseName = 'Introduction to SQL')
  AND s.StudentID IN (
        SELECT e.StudentID FROM Enrollments e
        JOIN Courses c ON e.CourseID = c.CourseID
        WHERE c.CourseName = 'Data Structures');
```
</details>

<details>
<summary>🔥 <b>Popular courses (more than 5 students)</b></summary>

```sql
SELECT c.CourseID, c.CourseName, COUNT(e.StudentID) AS StudentCount
FROM Courses c
JOIN Enrollments e ON c.CourseID = e.CourseID
GROUP BY c.CourseID, c.CourseName
HAVING COUNT(e.StudentID) > 5;
```
</details>

<details>
<summary>🪟 <b>Running total of enrollments</b></summary>

```sql
SELECT EnrollmentDate,
       COUNT(*) AS StudentsEnrolled,
       SUM(COUNT(*)) OVER (ORDER BY EnrollmentDate) AS RunningTotal
FROM Enrollments
GROUP BY EnrollmentDate
ORDER BY EnrollmentDate;
```
</details>

<details>
<summary>🎖️ <b>Senior or Junior level</b></summary>

```sql
SELECT StudentID, FirstName, LastName, EnrollmentDate,
       CASE
           WHEN EnrollmentDate < DATE_SUB(CURDATE(), INTERVAL 4 YEAR) THEN 'Senior'
           ELSE 'Junior'
       END AS StudentLevel
FROM Students;
```
</details>

<img src="assets/divider.svg" width="100%" alt="">

## 📊 Analytics

<div align="center"><img src="assets/bars.svg" width="100%" alt="Enrollments per course"></div>

```mermaid
xychart-beta
    title "Cumulative enrollments"
    x-axis ["Aug19", "Aug20", "Aug21", "Aug22", "Jan23", "Aug23", "Jan24", "Aug24", "Jan25"]
    y-axis "Enrollments" 0 --> 25
    line [2, 4, 5, 9, 11, 16, 18, 20, 21]
```

| 📌 Mission | ✅ Result |
|---|---|
| Students enrolled after 2022 | 8 |
| Courses with more than 5 students | SQL (11), Data Structures (6) |
| Students in both SQL and Data Structures | 5 |
| Students in SQL or Data Structures | 12 |
| Average course credits | 3.33 |
| Highest Computer Science salary | 90,000 |
| Students per department | Computer Science 11, Mathematics 9 |
| Senior students (as of Dec 2026) | 5 |

<details>
<summary>🕳️ <b>Anomaly report</b></summary>

- 📕 **Statistics** has no enrollments.
- 🙋 **Arjun Das** has no course once the CRUD test record is deleted.
- 🏷️ **Data Structures** is stored under Mathematics in this script.
</details>

<img src="assets/divider.svg" width="100%" alt="">

## 📸 Screenshots

<details open>
<summary><b>🗃️ Tables & CRUD</b></summary>
<br>
<p align="center"><img src="screenshots/1-tables.png" width="90%" alt="🗃️ Tables & CRUD"></p>
</details>

<details open>
<summary><b>🔍 Filters & GROUP BY</b></summary>
<br>
<p align="center"><img src="screenshots/2-filters-groupby.png" width="90%" alt="🔍 Filters & GROUP BY"></p>
</details>

<details open>
<summary><b>🧠 Subqueries</b></summary>
<br>
<p align="center"><img src="screenshots/3-subqueries.png" width="90%" alt="🧠 Subqueries"></p>
</details>

<details open>
<summary><b>🔗 Joins</b></summary>
<br>
<p align="center"><img src="screenshots/4-joins.png" width="90%" alt="🔗 Joins"></p>
</details>

<details open>
<summary><b>🪟 Functions, Window & CASE</b></summary>
<br>
<p align="center"><img src="screenshots/5-functions-window-case.png" width="90%" alt="🪟 Functions, Window & CASE"></p>
</details>


<img src="assets/divider.svg" width="100%" alt="">

## 🔮 Roadmap

- [ ] 📝 Add grades and GPA calculation
- [ ] 👨‍🏫 Link instructors to the courses they teach
- [ ] 👁️ Create views for common reports
- [ ] ⚙️ Add stored procedures for enrollment
- [ ] 🚀 Add indexes for faster searches

<div align="center">

<img src="assets/divider.svg" width="100%" alt="">

### ⭐ If this project helped you, drop a star ⭐

`> END OF TRANSMISSION`

</div>
