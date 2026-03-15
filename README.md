# customer-order-management1
# 🛒 Customer Order Management System
**Tools:** Python | MySQL | SQL  
**Skills:** Database Design · CRUD Operations · Business Analytics · Joins · Aggregations

---

## 📌 Project Overview
A relational database system built to manage customers, products, and orders 
for a retail business. Includes full CRUD operations via Python and 
business insight queries using SQL.

---

## 🗄️ Database Schema

| Table     | Key Columns                                      |
|-----------|--------------------------------------------------|
| customers | customer_id, name, email, city, signup_date      |
| products  | product_id, product_name, category, price        |
| orders    | order_id, customer_id, product_id, quantity, date|

---

## 📊 Business Questions Answered

| # | Question | SQL Concept Used |
|---|----------|-----------------|
| 1 | What is the total revenue? | SUM, JOIN |
| 2 | Who are the top 5 customers? | GROUP BY, ORDER BY |
| 3 | Which category earns most? | GROUP BY, JOIN |
| 4 | What is the monthly sales trend? | DATE_FORMAT, GROUP BY |
| 5 | Which products sell most? | SUM, ORDER BY |

---

## 🐍 Python CRUD Operations

| Operation | Function | Description |
|-----------|----------|-------------|
| CREATE | `add_customer()` | Add new customer |
| CREATE | `place_order()` | Place a new order |
| READ | `view_customers()` | List all customers |
| READ | `top_customers()` | Revenue-ranked customers |
| UPDATE | `update_order_status()` | Change order status |
| DELETE | `delete_customer()` | Remove a customer |

---

## 🔍 Sample Output
```
── TOP 5 CUSTOMERS BY REVENUE ─────────────
1. Rahul Sharma (Mumbai)  | Orders: 3 | Spent: ₹111,500
2. Amit Patel (Bangalore) | Orders: 2 | Spent: ₹93,000
3. Priya Singh (Delhi)    | Orders: 2 | Spent: ₹32,500
```

---

## ▶️ How to Run
```bash
pip install mysql-connector-python
mysql -u root -p < schema_and_queries.sql
python crud.py
```

---

## 👤 Author
**Mohammad Kaif** | Data Analyst  
📧 ashadkaif4@gmail.com
```

4. Click **"Commit changes"** → **"Commit directly to main"** → **"Commit changes"**

---

### 3E — Copy Your Link

Your GitHub repo link will be:
```
https://github.com/mohammad-kaif-data/customer-order-management
