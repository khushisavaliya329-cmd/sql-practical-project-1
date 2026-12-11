
<div align="center">

# ◈ DATA DIGGER

### E-Commerce Store Management System

**Dig into data. Discover insights. Understand SQL.**

A beginner-friendly MySQL project that organizes customers, products, orders, and sales details into one relational database.

![MySQL](https://img.shields.io/badge/Database-MySQL-4479A1?style=flat-square&logo=mysql&logoColor=white)
![SQL](https://img.shields.io/badge/Language-SQL-2F6F9F?style=flat-square)
![Level](https://img.shields.io/badge/Level-Beginner-64748b?style=flat-square)

</div>

---

## 01. The Idea

Data Digger is a practical database project based on an E-Commerce Store. It demonstrates how customer, product, order, and sales information can be stored, connected, updated, and explored using MySQL.

## 02. Project Overview

| Details | Information |
|---|---|
| Project Name | Data Digger |
| Domain | E-Commerce |
| Database | MySQL |
| Tool | MySQL Workbench |
| Tables | 4 |
| Sample Records | 22 |
| Level | Beginner |

## 03. Database Structure

The database contains four main tables.

| Table | Purpose |
|---|---|
| customers | Stores customer details |
| products | Stores product details and stock |
| orders | Stores customer orders |
| orderdetails | Stores products and quantities in orders |

### Database Relationship Diagram

```mermaid
erDiagram
    CUSTOMERS ||--o{ ORDERS : places
    ORDERS ||--o{ ORDERDETAILS : contains
    PRODUCTS ||--o{ ORDERDETAILS : appears_in
```

### How the tables connect

- One customer can place multiple orders.
- Each order belongs to a customer.
- One order can contain multiple products.
- Products are connected to orders through orderdetails.
- Primary keys and foreign keys maintain these relationships.

## 04. Project Workflow

```mermaid
flowchart TD
    A([Start]) --> B[Create Database]
    B --> C[Create Four Tables]
    C --> D[Set Primary and Foreign Keys]
    D --> E[Insert Sample Records]
    E --> F[Perform CRUD Operations]
    F --> G[Filter and Sort Data]
    G --> H[Apply Aggregate Functions]
    H --> I[View Results]
    I --> J([Finish])
```

## 05. Project Mind Map

```mermaid
mindmap
  root((DATA DIGGER))
    Customers
      Customer Details
      Address
      Email
    Products
      Product Name
      Price
      Stock
    Orders
      Order Date
      Total Amount
      Customer ID
    Order Details
      Product ID
      Quantity
      Subtotal
    SQL Features
      CRUD
      Clauses
      Operators
      Aggregate Functions
      Keys
```

## 06. SQL Features Used

| SQL Feature | Purpose |
|---|---|
| INSERT | Add records |
| SELECT | Display records |
| UPDATE | Modify records |
| DELETE | Remove records |
| WHERE | Filter data |
| ORDER BY | Sort records |
| BETWEEN | Find values in a range |
| AND | Apply multiple conditions |
| OR | Match either condition |
| NOT | Reverse a condition |
| GROUP BY | Group similar records |
| HAVING | Filter grouped results |
| LIMIT | Restrict results |
| SUM() | Calculate total |
| AVG() | Calculate average |
| MAX() | Find highest value |
| MIN() | Find lowest value |
| COUNT() | Count records |
| PRIMARY KEY | Uniquely identify records |
| FOREIGN KEY | Connect tables |
| ON DELETE CASCADE | Delete dependent records |

## 07. How to Run the Project

1. Open MySQL Workbench.
2. Connect to your MySQL server.
3. Open a new SQL query tab.
4. Open the data_digger.sql file.
5. Check the first command before running. DROP DATABASE deletes an existing database and its records.
6. Execute the SQL script.
7. Refresh the Schemas panel.
8. Expand data_digger and open Tables.

To check your database:

```sql
show databases;

use data_digger;

show tables;

select * from customers;
select * from products;
select * from orders;
select * from orderdetails;
```

## 08. Sample Dataset

| Table | Records |
|---|---:|
| Customers | 5 |
| Products | 5 |
| Orders | 5 |
| Order Details | 7 |
| **Total** | **22** |

## 09. What I Learned

- Creating databases and tables using MySQL.
- Performing CRUD operations.
- Using SQL clauses and operators.
- Working with aggregate functions.
- Understanding primary and foreign keys.
- Connecting related database tables.
- Managing and analysing sample e-commerce data.

## 10. Important Notes

- Run the setup script only when you want to create the database from the beginning.
- Running INSERT statements again can cause duplicate primary-key errors.
- ON DELETE CASCADE removes related dependent records.
- The revenue calculation uses SUM() on the subtotal column.
- Product summaries use product IDs and GROUP BY.

---

<div align="center">

### ◈ DATA DIGGER

**A small project. A practical step into databases.**

*Created as a beginner-level MySQL learning project.*

</div>

