<div align="center">

<img src="https://capsule-render.vercel.app/api?type=waving&color=gradient&height=200&section=header&text=Data%20Transformer&fontSize=55&animation=fadeIn" width="100%" alt="Data Transformer">

<img src="https://readme-typing-svg.demolab.com?font=Fira+Code&size=22&pause=1000&center=true&vCenter=true&width=600&lines=🔄+Turning+raw+data+into+insights;🔗+Joins+%7C+🪟+Window+Functions;🧠+Subqueries+%7C+CASE+Logic" alt="Typing animation">

![MySQL](https://img.shields.io/badge/MySQL-8.0+-4479A1?style=for-the-badge&logo=mysql&logoColor=white)
![Level](https://img.shields.io/badge/Level-Intermediate-blueviolet?style=for-the-badge)
![Tables](https://img.shields.io/badge/Tables-3-success?style=for-the-badge)

[🎯 About](#-about) • [🗺️ Schema](#️-schema) • [🚀 Run](#-how-to-run) • [🧰 Toolbox](#-sql-toolbox) • [📈 Results](#-results) • [📸 Screenshots](#-screenshots)

</div>

---

## 🎯 About

**Data Transformer** is a MySQL project that takes 👥 customer, 🛒 order and 👨‍💼 employee data and **joins, cleans, formats and ranks** it into useful information.

```mermaid
flowchart LR
    A[📥 Raw Data] --> B[🔗 Join] --> C[🧹 Clean] --> D[🎨 Format] --> E[📊 Analyze]
```

## 🗺️ Schema

```mermaid
erDiagram
    Customers ||--o{ Orders : places
    Customers {
        int CustomerID PK
        varchar FirstName
        varchar LastName
        varchar Email
        date RegistrationDate
    }
    Orders {
        int OrderID PK
        int CustomerID FK
        date OrderDate
        decimal TotalAmount
    }
    Employees {
        int EmployeeID PK
        varchar FirstName
        varchar LastName
        varchar Department
        date HireDate
        decimal Salary
    }
```

## 🚀 How to Run

1. 📥 Download `Data_Transformer.sql`
2. 🖥️ Open it in **MySQL Workbench**
3. ⚡ Click **Execute** and check the result tabs

> ⚠️ **Running again?** Execute `DROP DATABASE IF EXISTS DataTransformer;` first. This deletes the existing database and its data.

## 🧰 SQL Toolbox

| 🏷️ Category | 🔧 Used | 🎯 Purpose |
|---|---|---|
| 🔗 Joins | `INNER` `LEFT` `RIGHT` `UNION` | Combine customers and orders |
| 🧠 Subquery | `AVG()` | Find above-average salaries |
| 📅 Date | `CURDATE` `DATEDIFF` `DATE_FORMAT` | Order age and readable dates |
| ✂️ String | `CONCAT` `REPLACE` `UPPER` `LOWER` `TRIM` | Clean and format text |
| 🪟 Window | `SUM() OVER` `RANK() OVER` | Running total and ranking |
| 🔀 Logic | `CASE` | Discounts and salary bands |

<details>
<summary>🌐 <b>Full Outer Join in MySQL</b></summary>

MySQL has no `FULL OUTER JOIN`, so this project combines a `LEFT JOIN` and a `RIGHT JOIN` with `UNION`.

```sql
SELECT c.CustomerID, c.FirstName, o.OrderID
FROM Customers c LEFT JOIN Orders o ON c.CustomerID = o.CustomerID
UNION
SELECT c.CustomerID, c.FirstName, o.OrderID
FROM Customers c RIGHT JOIN Orders o ON c.CustomerID = o.CustomerID;
```
</details>

<details>
<summary>🪟 <b>Running Total</b></summary>

```sql
SELECT OrderID, OrderDate, TotalAmount,
       SUM(TotalAmount) OVER (ORDER BY OrderDate, OrderID) AS RunningTotal
FROM Orders;
```
</details>

## 📈 Results

### 🏆 Orders: Rank, Running Total and Discount

| OrderID | Amount | 🥇 Rank | ➕ Running Total | 🎁 Discount | 💵 Final |
|:---:|---:|:---:|---:|:---:|---:|
| 101 | 150.50 | 4 | 150.50 | 0% | 150.50 |
| 102 | 200.75 | 3 | 351.25 | 0% | 200.75 |
| 103 | 750.00 | 2 | 1101.25 | 5% | 712.50 |
| 104 | 1250.00 | 1 | 2351.25 | 10% | 1125.00 |

### 👨‍💼 Employee Salary Bands

| Employee | Department | Salary | Category |
|---|---|---:|:---:|
| Rahul Verma | IT | 85,000 | 🟢 High |
| Susan Lee | HR | 55,000 | 🟡 Medium |
| Mark Johnson | Sales | 50,000 | 🟡 Medium |
| Anita Rao | Finance | 30,000 | 🔴 Low |

💡 Only **Rahul Verma** earns above the average salary of 55,000. Alice Brown has no orders yet, so she appears in the `LEFT JOIN` but not the `INNER JOIN`.

## 📸 Screenshots
<img width="730" height="293" alt="Screenshot 2026-12-13 123810" src="https://github.com/user-attachments/assets/9e0c9af0-a8b7-4451-b957-89e8ca71dbe3" />
<img width="731" height="327" alt="Screenshot 2026-12-13 123747" src="https://github.com/user-attachments/assets/8b99e31f-8a38-4f5f-8680-3b2a601e2465" />
<img width="752" height="337" alt="Screenshot 2026-12-13 123924" src="https://github.com/user-attachments/assets/3e3107b8-9713-44c3-a2e3-464401bc1ba5" />
<img width="787" height="330" alt="Screenshot 2026-12-13 123903" src="https://github.com/user-attachments/assets/cb64583e-60f2-41e3-ba18-61fc88794819" />
<img width="710" height="382" alt="Screenshot 2026-12-13 123846" src="https://github.com/user-attachments/assets/9f57b6d7-8719-4b42-90f2-f91e963211e8" />




<details open>
<summary><b>🗃️ Tables & Data</b></summary>
<br>
<p align="center"><img src="screenshots/1-tables.png" width="90%" alt="🗃️ Tables & Data"></p>
</details>

<details open>
<summary><b>🔗 Joins</b></summary>
<br>
<p align="center"><img src="screenshots/2-joins.png" width="90%" alt="🔗 Joins"></p>
</details>

<details open>
<summary><b>📅 Subquery & Date Functions</b></summary>
<br>
<p align="center"><img src="screenshots/3-subquery-date.png" width="90%" alt="📅 Subquery & Date Functions"></p>
</details>

<details open>
<summary><b>✂️ String Functions</b></summary>
<br>
<p align="center"><img src="screenshots/4-string.png" width="90%" alt="✂️ String Functions"></p>
</details>

<details open>
<summary><b>🪟 Window Functions & CASE</b></summary>
<br>
<p align="center"><img src="screenshots/5-window-case.png" width="90%" alt="🪟 Window Functions & CASE"></p>
</details>

---

<div align="center">

### ⭐ Found it helpful? Give it a star! ⭐

<img src="https://capsule-render.vercel.app/api?type=waving&color=gradient&height=100&section=footer" width="100%" alt="">

</div>
