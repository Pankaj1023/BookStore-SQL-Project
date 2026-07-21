# 📚 Book Store Management System | SQL Project

## 📌 Project Overview

This project is a Book Store Management System developed using PostgreSQL. It demonstrates the design of a relational database and the use of SQL to manage and analyze bookstore data.

The project covers database creation, table relationships, data import from CSV files, and various SQL queries for extracting meaningful business insights.

---

## 🛠️ Technologies Used

- PostgreSQL
- SQL
- pgAdmin 4
- CSV Files
- Git & GitHub

---

## 🗂️ Database Structure

The project consists of the following tables:

### 📖 Books
Stores information about books available in the bookstore.

- Book ID
- Title
- Author
- Genre
- Published Year
- Price
- Stock

### 👤 Customers
Stores customer details.

- Customer ID
- Name
- Email
- Phone
- City
- Country

### 🛒 Orders
Stores book purchase records.

- Order ID
- Customer ID
- Book ID
- Order Date
- Quantity
- Total Amount

---

## 🔗 Database Relationships

- One Customer can place multiple Orders.
- One Book can be ordered multiple times.
- Orders table connects Customers and Books using Foreign Keys.

---

## 📊 SQL Concepts Covered

- Database & Table Creation
- Primary Key
- Foreign Key
- Constraints
- CSV Data Import
- SELECT Statements
- WHERE Clause
- ORDER BY
- GROUP BY
- HAVING
- Aggregate Functions
- INNER JOIN
- LEFT JOIN
- RIGHT JOIN
- FULL OUTER JOIN
- CROSS JOIN
- SELF JOIN
- CASE Expression
- COALESCE Function
- Window Functions
- Subqueries

---

## 📈 Sample Business Queries

Some of the SQL queries implemented in this project include:

- Find the best-selling books.
- Calculate total sales by author.
- Display customers with multiple orders.
- Find the customer who spent the most.
- Calculate remaining stock after fulfilling orders.
- Retrieve total revenue generated.
- Analyze book sales by genre.
- List customers based on purchase history.

---

## 📂 Project Files

```text
BookStore_SQL_Project/
│
├── books.csv
├── customer.csv
├── orders.csv
├── schema.sql
├── queries.sql
└── README.md
```

---

## 🎯 Learning Outcomes

Through this project, I gained practical experience in:

- Designing relational databases
- Writing optimized SQL queries
- Working with CSV datasets
- Managing table relationships
- Performing business data analysis using SQL

---

## 👨‍💻 Author

**Pankaj Sharma**

B.Tech CSE (Data Science)

Passionate about Data Analytics, SQL, Python, and Business Intelligence.

GitHub: https://github.com/Pankaj1023

---

## ⭐ Support

If you found this project useful, consider giving it a ⭐ on GitHub.
