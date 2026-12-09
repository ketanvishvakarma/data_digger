# Data_Digger – MySQL Database Project

## 📌 Project Overview

**Data_Digger** is a MySQL database management project designed to store and manage customer information, orders, products, and order details.

This project demonstrates basic SQL operations such as creating databases, creating tables, inserting records, updating data, deleting records, filtering data, sorting data, and performing aggregate functions.

## 🛠️ Technologies Used

- MySQL
- SQL
- MySQL Workbench

## 🗄️ Database Name

`Data_Digger`

## 📊 Database Tables

This project contains four main tables:

### 1. Customers Table

Stores customer information.

| Column | Data Type | Description |
|---|---|---|
| CustomerID | INT | Primary Key |
| Name | VARCHAR(30) | Customer Name |
| Email | VARCHAR(30) | Customer Email |
| Address | VARCHAR(50) | Customer Address |

### 2. Orders Table

Stores customer order information.

| Column | Data Type | Description |
|---|---|---|
| OrderID | INT | Primary Key |
| CustomerID | INT | Foreign Key |
| OrderDate | DATE | Order Date |
| TotalAmount | INT | Total Order Amount |

### 3. Products Table

Stores product information.

| Column | Data Type | Description |
|---|---|---|
| ProductID | INT | Primary Key |
| ProductName | VARCHAR(30) | Product Name |
| Price | DECIMAL(10,2) | Product Price |
| Stock | INT | Available Stock |

### 4. OrderDetails Table

Stores individual product details for each order.

| Column | Data Type | Description |
|---|---|---|
| OrderDetailID | INT | Primary Key |
| OrderID | INT | Foreign Key |
| ProductID | INT | Foreign Key |
| Quantity | INT | Product Quantity |
| SubTotal | DECIMAL(10,2) | Subtotal Amount |

## 🔑 SQL Concepts Covered

This project covers the following SQL concepts:

- **CREATE DATABASE** – Creates a new database.
- **CREATE TABLE** – Creates database tables.
- **INSERT INTO** – Inserts records into tables.
- **SELECT** – Retrieves data from tables.
- **WHERE** – Filters records based on conditions.
- **UPDATE** – Modifies existing records.
- **DELETE** – Deletes records from tables.
- **ORDER BY** – Sorts records in ascending or descending order.
- **BETWEEN** – Retrieves records within a specified range.
- **GROUP BY** – Groups records based on columns.
- **LIMIT** – Restricts the number of records.
- **PRIMARY KEY** – Uniquely identifies each record.
- **FOREIGN KEY** – Establishes relationships between tables.
- **Aggregate Functions** – Uses MAX(), MIN(), AVG(), SUM(), and COUNT().

## 📈 Queries Performed

Some important operations performed in this project:

1. Display all customer records.
2. Update customer addresses.
3. Search customers by name.
4. Delete customer records.
5. Retrieve orders by CustomerID.
6. Update order amounts.
7. Find orders between specific dates.
8. Calculate the highest, lowest, and average order amounts.
9. Display products in descending order of price.
10. Update product prices.
11. Find products within a specific price range.
12. Calculate maximum and minimum product prices.
13. Calculate total revenue for each order.
14. Find the top 3 best-selling products.
15. Count how many times each product has been sold.

## ▶️ How to Run the Project

1. Install MySQL Server and MySQL Workbench.
2. Open MySQL Workbench.
3. Create a new SQL query tab.
4. Copy the project SQL code from `Data_Digger.sql`.
5. Execute the SQL script.
6. Refresh the Schemas section.
7. Select the `Data_Digger` database.
8. Run SELECT queries to view the results.

## 🎯 Project Objectives

- Understand relational database management.
- Learn how to create and manage tables.
- Practice CRUD operations.
- Understand primary keys and foreign keys.
- Perform data filtering and sorting.
- Analyze sales and product information using aggregate functions.

## 📁 Project Structure

```plaintext
Data_Digger/
│
├── README.md
├── Data.sql
└── output.txt

```


## 👨‍💻 Author

** KETAN KUMAR **

