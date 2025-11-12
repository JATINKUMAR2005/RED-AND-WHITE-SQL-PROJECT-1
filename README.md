# Data Digger SQL Project

## 📘 Objective
This is a beginner-friendly SQL project called **Data Digger**. It helps you practice creating and managing a relational database using **MySQL**. The project simulates a small e-commerce system where you can manage customers, products, and orders.

---

## 🧱 Database Structure
The project contains **four relational tables**:

### 1️⃣ Customers Table
| Field | Type | Description |
|--------|------|--------------|
| CustomerID | INT | Primary Key |
| Name | VARCHAR(100) | Customer Name |
| Email | VARCHAR(100) | Customer Email |
| Address | VARCHAR(200) | Customer Address |

### 2️⃣ Orders Table
| Field | Type | Description |
|--------|------|--------------|
| OrderID | INT | Primary Key |
| CustomerID | INT | Foreign Key from Customers |
| OrderDate | DATE | Date of Order |
| TotalAmount | DECIMAL(10,2) | Total Price of the Order |

### 3️⃣ Products Table
| Field | Type | Description |
|--------|------|--------------|
| ProductID | INT | Primary Key |
| ProductName | VARCHAR(100) | Product Name |
| Price | DECIMAL(10,2) | Product Price |
| Stock | INT | Available Stock |

### 4️⃣ OrderDetails Table
| Field | Type | Description |
|--------|------|--------------|
| OrderDetailID | INT | Primary Key |
| OrderID | INT | Foreign Key from Orders |
| ProductID | INT | Foreign Key from Products |
| Quantity | INT | Quantity Ordered |
| SubTotal | DECIMAL(10,2) | Total = Price × Quantity |

---

## 🧩 Tasks Performed
The project covers all basic SQL operations:

### 🧑‍💼 Customers Table
- Insert at least 5 sample customers
- Retrieve all customers
- Update a customer’s address
- Delete a customer
- Display all customers named “Alice”

### 📦 Orders Table
- Insert at least 5 orders
- Retrieve all orders made by a customer
- Update an order’s total amount
- Delete an order
- Show orders placed in the last 30 days
- Find highest, lowest, and average order amount

### 🛍️ Products Table
- Insert at least 5 products
- Retrieve all products (sorted by price)
- Update product price
- Delete out-of-stock products
- Retrieve products priced between ₹500 and ₹2000
- Find most expensive and cheapest product

### 🧾 OrderDetails Table
- Insert at least 5 order details
- Retrieve order details for a specific order
- Calculate total revenue using `SUM()`
- Retrieve top 3 most ordered products
- Count how many times a product has been sold using `COUNT()`

---

## ⚙️ How to Run the Project

1. **Open MySQL Workbench** or any MySQL client.
2. **Create a new SQL file** named `data_digger_project.sql`.
3. Copy all the SQL code into the file.
4. Execute the code step by step (or run the full file at once).
5. Check results using the provided SELECT queries.

---

## 📤 GitHub Submission Steps
1. Create a new repository on GitHub called **Data-Digger**.
2. Upload the following files:
   - `data_digger_project.sql` (main project file)
   - `README.md` (this documentation file)
3. Commit and push changes.
4. Submit the repository link to your instructor.

---

## ✅ Tips
- Always check your table relationships (Foreign Keys) before deleting data.
- Use `SELECT * FROM table_name;` often to verify your updates.
- Modify sample data as needed for your practice.

---

## 🎯 Expected Learning Outcomes
- Understand SQL table creation and relationships.
- Practice CRUD operations.
- Learn basic aggregate functions (SUM, COUNT, AVG, MIN, MAX).
- Manage a small-scale e-commerce-like database.

---

**Author:** Jaden  
**Project:** Data Digger (SQL Beginner Project)  
**Database Used:** MySQL
