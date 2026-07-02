# 🛒 E-commerce Database System

A fully designed relational database system for managing an E-commerce platform.  
This project demonstrates database design concepts including ER modeling, mapping, and normalization up to 3NF.

---

## 📌 Features

- Manage stores, products, and customers  
- Handle orders and order details  
- Track payments and shipments  
- Maintain employee and manager structure  

---

## 🧱 Database Structure

The system includes the following main entities:

- STORE  
- PRODUCT  
- CUSTOMER  
- ORDER  
- ORDER_ITEM  
- PAYMENT  
- SHIPMENT  
- EMPLOYEE  

---

## 🔄 Normalization

The database is normalized up to **Third Normal Form (3NF)**:

- Eliminated redundancy  
- Removed transitive dependencies  
- Separated PAYMENT and SHIPMENT into independent tables  

---

## ⚙️ Files Included

- `schema.sql` → Database structure  
- `data.sql` → Sample data  
- `queries.sql` → Example queries  
- `docs/` → Documentation (ERD, Mapping, Normalization)  

---

## 🚀 How to Run

1. Open MySQL Workbench  
2. Run `schema.sql`  
3. Run `data.sql`  
4. Execute queries from `queries.sql`  

---

## 👨‍💻 Author

Shawky Mohamed