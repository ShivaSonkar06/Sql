<div align="center">

# ⛏️ Data Digger 📊

### 🛒 A MySQL E-Commerce Database Project

![MySQL](https://img.shields.io/badge/MySQL-8.0+-4479A1?style=for-the-badge&logo=mysql&logoColor=white)
![SQL](https://img.shields.io/badge/SQL-CRUD_%7C_Joins-orange?style=for-the-badge)
![Level](https://img.shields.io/badge/Level-Beginner-success?style=for-the-badge)

**✨ Create • Insert • Update • Delete • Analyze ✨**

[🎯 About](#-about) • [🗺️ Schema](#️-database-schema) • [🚀 Run](#-how-to-run) • [🔍 Queries](#-queries) • [📈 Insights](#-key-insights)

</div>

---

## 🎯 About

**Data Digger** manages the 👥 customers, 🛒 orders, 📦 products and 🧾 order details of a small online store, and digs out useful business insights with SQL.

## 🌟 Features

- 🔐 **Data integrity** with primary keys, foreign keys and unique emails
- 🔄 **CRUD operations** to add, view, update and delete records
- 🔗 **Joins** to connect order lines with products
- 🧮 **Aggregations** for revenue, averages and top sellers
- 📅 **Date filtering** for orders from the last 30 days

## 🗺️ Database Schema

```mermaid
erDiagram
    Customers ||--o{ Orders : places
    Orders ||--o{ OrderDetails : contains
    Products ||--o{ OrderDetails : appears_in
```

| Table | 🔑 Key | 📋 Other Columns |
|---|---|---|
| 👥 `Customers` | CustomerID | Name, Email, Address |
| 🛒 `Orders` | OrderID | CustomerID 🔗, OrderDate, TotalAmount |
| 📦 `Products` | ProductID | ProductName, Price, Stock |
| 🧾 `OrderDetails` | OrderDetailID | OrderID 🔗, ProductID 🔗, Quantity, SubTotal |

## 🚀 How to Run

1. 📥 Download `Data_Digger.sql`
2. 🖥️ Open it in **MySQL Workbench**
3. ⚡ Click **Execute**
4. 🎉 Check the result tabs

> ⚠️ **Running again?** Execute `DROP DATABASE IF EXISTS DataDigger;` first. This deletes the existing database and its data.

## 🔍 Queries

<details>
<summary>💰 <b>Total Revenue</b></summary>

```sql
SELECT SUM(SubTotal) AS TotalRevenue
FROM OrderDetails;
```
</details>

<details>
<summary>🏆 <b>Top 3 Products</b></summary>

```sql
SELECT p.ProductID, p.ProductName, SUM(od.Quantity) AS TotalQuantityOrdered
FROM OrderDetails od
JOIN Products p ON od.ProductID = p.ProductID
GROUP BY p.ProductID, p.ProductName
ORDER BY TotalQuantityOrdered DESC, p.ProductID
LIMIT 3;
```
</details>

<details>
<summary>📅 <b>Orders from the Last 30 Days</b></summary>

```sql
SELECT * FROM Orders
WHERE OrderDate >= CURDATE() - INTERVAL 30 DAY
  AND OrderDate <= CURDATE();
```
</details>

## 📈 Key Insights

| 📌 Metric | 🔢 Value |
|---|---|
| 💰 Total Revenue | **₹11,800** |
| 🔺 Highest Order | ₹8,000 |
| 🔻 Lowest Order | ₹1,000 |
| ⚖️ Average Order | ₹2,950 |
| 🥇 Top Product | Mouse (2 units) |
| 💎 Costliest Product | Monitor (₹8,000) |
| 🪙 Cheapest Product | USB Cable (₹300) |


## screenshots
<img width="847" height="418" alt="Screenshot 2026-12-13 114019" src="https://github.com/user-attachments/assets/2a4a25e2-c363-4af2-ba65-0767bab8b6bc" />
<img width="795" height="572" alt="Screenshot 2026-12-13 113942" src="https://github.com/user-attachments/assets/7d1e284e-c8b4-4195-b453-7b3b544fe8a2" />
<img width="805" height="491" alt="Screenshot 2026-12-13 113923" src="https://github.com/user-attachments/assets/dea668ca-083c-4250-af20-750ce18ebf37" />
<img width="857" height="401" alt="Screenshot 2026-12-13 113848" src="https://github.com/user-attachments/assets/3fdae568-e990-4498-b0ce-27981ecaf00a" />
<img width="822" height="443" alt="Screenshot 2026-12-13 113812" src="https://github.com/user-attachments/assets/9ea51cbc-6dc4-47a5-bb5b-d687beaea6e5" />
<img width="827" height="380" alt="Screenshot 2026-12-13 113744" src="https://github.com/user-attachments/assets/b828ba5b-e092-41ea-9dc3-c24862689568" />
<img width="748" height="501" alt="Screenshot 2026-12-13 113730" src="https://github.com/user-attachments/assets/0b746b54-856c-4554-b35a-d7a159e259ad" />
<img width="786" height="462" alt="Screenshot 2026-12-13 113703" src="https://github.com/user-attachments/assets/70ee8c4e-45ab-4ec6-a397-431d891295d2" />
<img width="810" height="392" alt="Screenshot 2026-12-13 113632" src="https://github.com/user-attachments/assets/efc9b12f-c9f0-4ba9-8c28-ee1f2664682e" />
<img width="768" height="381" alt="Screenshot 2026-12-13 113616" src="https://github.com/user-attachments/assets/1a9b3508-6ecd-4730-b011-3029f6a8c8d9" />
<img width="788" height="610" alt="Screenshot 2026-12-13 113522" src="https://github.com/user-attachments/assets/c53ff3ea-a4f6-4765-80bb-0203ae22b761" />

## 🎓 What I Learned

✅ Database design  ✅ Table relationships  ✅ Data manipulation  ✅ Subqueries  ✅ Aggregate functions

---

<div align="center">

### ⭐ Liked this project? Give it a star! ⭐

⛏️ **Happy Digging!** 🚀

</div>
