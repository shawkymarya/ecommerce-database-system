# 🔄 Mapping (ERD → Relational Schema)

This document represents the transformation from the E-R diagram to the relational schema for the E-commerce System.

---

## 🏪 STORE

STORE(  
 id PRIMARY KEY,  
 name,  
 city,  
 address,  
 manager_id FOREIGN KEY → EMPLOYEE(id)  
)

---

## 📦 PRODUCT

PRODUCT(  
 id PRIMARY KEY,  
 name,  
 price,  
 stock_quantity,  
 category,  
 store_id FOREIGN KEY → STORE(id)  
)

---

## 👤 CUSTOMER

CUSTOMER(  
 id PRIMARY KEY,  
 name,  
 email,  
 phone,  
 address  
)

---

## 🧾 ORDER

ORDER(  
 id PRIMARY KEY,  
 order_date,  
 total_amount,  
 status,  
 shipment_date,  
 delivery_date,  
 shipment_status,  
 payment_id,  
 payment_amount,  
 payment_method,  
 customer_id FOREIGN KEY → CUSTOMER(id)  
)

---

## 👨‍💼 EMPLOYEE

EMPLOYEE(  
 id PRIMARY KEY,  
 name,  
 role,  
 store_id FOREIGN KEY → STORE(id)  
)

---

## 🛒 ORDER_ITEM (Associative Table)

ORDER_ITEM(  
 order_id PRIMARY KEY, FOREIGN KEY → ORDER(id),  
 product_id PRIMARY KEY, FOREIGN KEY → PRODUCT(id),  
 quantity,  
 subtotal  
)

---

## 📌 Notes

- The **many-to-many relationship** between ORDER and PRODUCT is resolved using ORDER_ITEM.  
- Composite Primary Key in ORDER_ITEM = (order_id, product_id).  
- Manager is represented using **manager_id** in STORE (1:1 relationship).  
- Payment and Shipment attributes are embedded in ORDER.  

---