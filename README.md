# 🛒 SanShop Database Management System

## 📖 Project Overview

SanShop is a MySQL-based E-Commerce Database Management System designed to manage customers, products, orders, order items, and payments. The project demonstrates the use of SQL concepts such as database creation, table relationships, primary keys, foreign keys, joins, aggregate functions, grouping, sorting, and data analysis.

This project is suitable for beginners who want to practice SQL database design and querying using a real-world online shopping scenario.

---

## ✨ Features

* Customer management
* Product inventory management
* Order management
* Order item tracking
* Payment management
* Relational database design using foreign keys
* SQL queries for reporting and analysis

---

## 🗂 Database Schema

The project contains the following tables:

### Customers

Stores customer information.

* Customer ID
* Name
* Email
* City
* Signup Date

### Products

Stores product details.

* Product ID
* Product Name
* Price
* Stock
* Category

### Orders

Stores customer orders.

* Order ID
* Customer ID
* Order Date
* Order Status

### Order Items

Stores products included in each order.

* Order Item ID
* Order ID
* Product ID
* Quantity

### Payments

Stores payment information.

* Payment ID
* Order ID
* Payment Mode
* Amount
* Payment Date

---

## 🔗 Database Relationships

* One customer can place multiple orders.
* One order can contain multiple products.
* One product can appear in multiple orders.
* Each order has one payment record.

---

## 🛠 Technologies Used

* MySQL
* SQL
* MySQL Workbench (recommended)

---

## 📂 Project Structure

```
SanShop/
│
├── schema.sql          # Database and table creation
├── sample_data.sql     # Sample records for all tables
├── queries.sql         # SQL practice queries
└── README.md
```

---

## 🚀 How to Run

1. Open MySQL Workbench (or any MySQL client).
2. Execute the `schema.sql` file to create the database and tables.
3. Run the `sample_data.sql` file to insert sample records.
4. Execute the queries in `queries.sql` to practice SQL concepts.

---

## 📊 Sample SQL Operations

This project includes examples of:

* CREATE DATABASE
* CREATE TABLE
* INSERT INTO
* SELECT
* WHERE
* ORDER BY
* GROUP BY
* HAVING
* INNER JOIN
* LEFT JOIN
* RIGHT JOIN
* Aggregate Functions (SUM, AVG, COUNT, MAX, MIN)
* Subqueries

Example:

```sql
SELECT p.product_name,
       SUM(oi.quantity) AS total_sold
FROM products p
JOIN order_items oi
ON p.product_id = oi.product_id
GROUP BY p.product_name
ORDER BY total_sold DESC;
```

---

## 🎯 Learning Objectives

After completing this project, you will understand:

* Relational database design
* Primary and foreign keys
* SQL joins
* Aggregate functions
* Data grouping
* Sorting data
* Database normalization
* Writing real-world SQL queries

---

## 📌 Future Improvements

* Add suppliers table
* Add shopping cart functionality
* Add employee management
* Product reviews and ratings
* Discount and coupon management
* Stored procedures
* Triggers
* Views
* Indexing for performance optimization

---

## 👨‍💻 Author

**Your Name**

GitHub: https://github.com/your-username

---

## 📄 License

This project is created for educational and learning purposes.
