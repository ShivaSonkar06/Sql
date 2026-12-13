<div align="center">

<img src="https://capsule-render.vercel.app/api?type=waving&color=gradient&height=200&section=header&text=University%20Database&fontSize=50&animation=fadeIn" width="100%" alt="University Database">

<img src="https://readme-typing-svg.demolab.com?font=Fira+Code&size=22&pause=1000&center=true&vCenter=true&width=600&lines=🎓+Students+%7C+Courses+%7C+Instructors;🔗+Joins+%26+Subqueries;🪟+Window+Functions+%26+CASE" alt="Typing animation">

![MySQL](https://img.shields.io/badge/MySQL-8.0+-4479A1?style=for-the-badge&logo=mysql&logoColor=white)
![Level](https://img.shields.io/badge/Level-Intermediate-blueviolet?style=for-the-badge)
![Tables](https://img.shields.io/badge/Tables-5-success?style=for-the-badge)

[🎯 About](#-about) • [🗺️ Schema](#️-schema) • [🚀 Run](#-how-to-run) • [🧰 Toolbox](#-sql-toolbox) • [📈 Results](#-results) • [📊 Charts](#-visual-analytics) • [🔎 Insights](#-deep-insights) • [📸 Screenshots](#-screenshots)

</div>

---

## 🎯 About

**UniversityDB** is a MySQL project that manages 🎓 students, 📚 courses, 🏛️ departments, 👨‍🏫 instructors and 📝 enrollments, and answers real academic questions with SQL.

```mermaid
flowchart LR
    A[🏗️ Create] --> B[📥 Insert] --> C[🔄 CRUD] --> D[🔗 Query] --> E[📊 Analyze]
```

## 🗺️ Schema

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

## 🚀 How to Run

1. 📥 Download `Final_pr.sql`
2. 🖥️ Open it in **MySQL Workbench**
3. ⚡ Click **Execute** and check the result tabs

> ⚠️ **Running again?** Execute `DROP DATABASE IF EXISTS UniversityDB;` first. This deletes the existing database and its data.

## 🧰 SQL Toolbox

| 🏷️ Category | 🔧 Used | 🎯 Purpose |
|---|---|---|
| 🔄 CRUD | `INSERT` `SELECT` `UPDATE` `DELETE` | Manage records in all 5 tables |
| 🔗 Joins | `INNER` `LEFT` | Connect students, courses and departments |
| 🧠 Subqueries | `IN` | Find students by course conditions |
| 📊 Aggregates | `COUNT` `AVG` `MAX` `HAVING` | Summaries and popular courses |
| 📅 Date and String | `YEAR` `DATE_SUB` `CONCAT` | Enrollment year and full names |
| 🪟 Window | `SUM() OVER` | Running total of enrollments |
| 🔀 Logic | `CASE` | Senior or Junior level |

<details>
<summary>🌟 <b>Students in both SQL and Data Structures</b></summary>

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

## 📈 Results

| 📌 Question | ✅ Answer |
|---|---|
| Students enrolled after 2022 | 8 |
| Courses with more than 5 students | SQL (11), Data Structures (6) |
| Students in both SQL and Data Structures | 5 |
| Students in SQL or Data Structures | 12 |
| Average course credits | 3.33 |
| Highest Computer Science salary | 90,000 |
| Total enrollments | 21 |

### 🏛️ Students per Department

| Department | Students |
|---|:---:|
| 💻 Computer Science | 11 |
| ➗ Mathematics | 9 |

## 📊 Visual Analytics

### 👥 Enrollments per Course

```mermaid
pie showData
    title 21 Enrollments
    "Introduction to SQL" : 11
    "Data Structures" : 6
    "Calculus" : 2
    "Database Systems" : 1
    "Linear Algebra" : 1
```

### 📈 Enrollment Growth (Running Total)

```mermaid
xychart-beta
    title "Total enrollments by date"
    x-axis ["Aug19", "Aug20", "Aug21", "Aug22", "Jan23", "Aug23", "Jan24", "Aug24", "Jan25"]
    y-axis "Enrollments" 0 --> 25
    line [2, 4, 5, 9, 11, 16, 18, 20, 21]
```

## 🔎 Deep Insights

<details>
<summary>🎓 <b>Who enrolled after 2022?</b></summary>

Rahul Sharma, Priya Verma, Amit Patel, Rohan Mehta, Sneha Iyer, Vikram Joshi, Pooja Nair and Arjun Das.
</details>

<details>
<summary>🤝 <b>Who takes both SQL and Data Structures?</b></summary>

John Doe, Rahul Sharma, Priya Verma, Amit Patel and Neha Gupta.
</details>

<details>
<summary>🏅 <b>Senior students (as of December 2026)</b></summary>

John Doe, Jane Smith, Neha Gupta, Karan Singh and Anita Rao. A student is Senior when enrolled more than 4 years before the day the query runs.
</details>

<details>
<summary>🕳️ <b>Gaps in the data</b></summary>

- 📕 **Statistics** has no enrollments.
- 🙋 **Arjun Das** has no course after the CRUD test record is deleted.
</details>

### 💼 Instructor Salaries

| Instructor | Department | Salary |
|---|---|---:|
| 🥇 Alice Johnson | Computer Science | 90,000 |
| 🥈 Sunita Kapoor | Computer Science | 85,000 |
| 🥉 Robert Brown | Mathematics | 75,000 |
| David Miller | Mathematics | 70,000 |

## 🛡️ Data Integrity

| Rule | How it is enforced |
|---|---|
| 🔑 Every record is unique | `PRIMARY KEY` on all 5 tables |
| 🔗 Links stay valid | 5 `FOREIGN KEY` constraints |
| 📧 No duplicate emails | `UNIQUE` on student and instructor email |
| 🚫 No double enrollment | `UNIQUE (StudentID, CourseID)` |

## 📁 Project Structure

```text
UniversityDB/
├── 📄 Final_pr.sql
├── 📘 README.md
└── 📸 screenshots/
```

## 🔮 Future Enhancements

- [ ] 📝 Add grades and GPA calculation
- [ ] 👨‍🏫 Link instructors to the courses they teach
- [ ] 👁️ Create views for common reports
- [ ] ⚙️ Add stored procedures for enrollment
- [ ] 🚀 Add indexes for faster searches

## 📸 Screenshots

<img width="935" height="397" alt="Screenshot 2026-12-13 132326" src="https://github.com/user-attachments/assets/b352033e-8072-4b86-90f5-245c48ce51fd" />
<img width="1017" height="457" alt="Screenshot 2026-12-13 132257" src="https://github.com/user-attachments/assets/7f8e61aa-c19b-4129-af65-018c13d81a1b" />
<img width="972" height="422" alt="Screenshot 2026-12-13 132236" src="https://github.com/user-attachments/assets/de0727f6-d6f4-4407-9c6b-2d064bb3ae01" />
<img width="990" height="435" alt="Screenshot 2026-12-13 132224" src="https://github.com/user-attachments/assets/a283f76e-ceee-41c6-9baf-450abd68fecd" />
<img width="982" height="402" alt="Screenshot 2026-12-13 132149" src="https://github.com/user-attachments/assets/23362bd4-8757-4922-82a0-3d85047cb274" />
<img width="1003" height="405" alt="Screenshot 2026-12-13 132130" src="https://github.com/user-attachments/assets/5f5ed02b-8955-4d2c-90eb-fc195f3aa7d7" />
<img width="1002" height="375" alt="Screenshot 2026-12-13 132056" src="https://github.com/user-attachments/assets/9491e8f5-9baf-4ecb-b9a0-1ebbf9ddb934" />
<img width="1016" height="387" alt="Screenshot 2026-12-13 132017" src="https://github.com/user-attachments/assets/608f0958-c58f-491a-8b56-057c2b43ef01" />
<img width="1056" height="397" alt="Screenshot 2026-12-13 132001" src="https://github.com/user-attachments/assets/e1a9cf7c-674e-477a-86f9-f93914cd8587" />
<img width="1021" height="371" alt="Screenshot 2026-12-13 131929" src="https://github.com/user-attachments/assets/89378673-6b4f-49a9-b4bc-8c89fc877190" />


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

---

<div align="center">

### ⭐ Found it helpful? Give it a star! ⭐

<img src="https://capsule-render.vercel.app/api?type=waving&color=gradient&height=100&section=footer" width="100%" alt="">

</div>
