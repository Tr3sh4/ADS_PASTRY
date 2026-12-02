# 🧁 Pastry Shop Inventory and Transaction Management System

A **desktop management system for a pastry shop**, built with **Oracle Forms** and **Oracle Database**. It automates sales, customer orders, inventory, and financial records, and keeps an audit log of user actions — replacing manual, error-prone record keeping.

This project was made at the **Technological Institute of the Philippines – Quezon City**, S.Y. 2025–2026.

---

## ✨ Features

- **Login** with role-based access (Admin, Manager, Cashier, Inventory Staff)
- **Main Menu / Maintenance** – manage products, ingredients, suppliers, and users
- **Sales** – record sales with payment method (Cash, Card, GCash), discounts, and returns
- **Ordering** – manage customer orders with delivery date and status (Pending, Completed, Cancelled)
- **Financial Transactions** – record income and expenses
- **Audit Log** – track which user did what action and in which module
- **Sales Reports**

---

## 🛠️ Tech Stack

| Category | Technology |
|---|---|
| Front End | Oracle Forms Developer |
| Database | Oracle Database (SQL, PL/SQL) |
| Reports | Oracle Reports Builder |

---

## 🗃️ Database Tables

| Table | Purpose |
|---|---|
| `User_Management` | System users and their roles |
| `Product` | Pastry products, prices, and stock |
| `Supplier` | Ingredient suppliers |
| `Ingredients` | Ingredient stock and expiry dates |
| `Product_Ingredient` | Ingredients needed for each product |
| `Sales` / `Sales_Detail` | Sales records and items sold |
| `Orders_Management` / `Orders_management_items` | Customer orders and items |
| `Financial_Transactions` | Income and expense records |
| `Audit_Log` | History of user actions |

---

## 📂 Project Structure

```
ADS_PASTRY/
├── forms/
│   ├── LOGIN.fmb                 # Login screen
│   ├── MAIN.fmb                  # Main menu and maintenance
│   ├── SALES.fmb                 # Sales transactions
│   ├── ORDERING.fmb              # Customer orders
│   ├── FINANCIAL_AND_AUDIT.fmb   # Financial transactions and audit log
│   └── PROJECT_SALES.fmb         # Sales report form
└── database/
    └── schema.sql                # CREATE TABLE statements
```

---

## 🚀 How to Run

1. Install **Oracle Database** and **Oracle Forms Developer**.
2. Open **SQL*Plus** or **SQL Developer**, log in to your schema, and run **`database/schema.sql`** to create the tables.
3. Open the `.fmb` files in **Oracle Forms Builder** and connect to your database.
4. Compile each form (**Ctrl + T**), then run **`LOGIN.fmb`**.

> 💡 Some forms open other forms using a file path from our development computer. Update the paths inside `OPEN_FORM(...)` to match where you saved the forms.
