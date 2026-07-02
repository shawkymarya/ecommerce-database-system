# 📊 Normalization (Up to 3NF)

This document explains the normalization process for the E-commerce System database up to Third Normal Form (3NF).

---

## 🧾 Step 1: First Normal Form (1NF)

A relation is in 1NF if:
- All attributes are atomic (no repeating groups).
- Each field contains only a single value.

### ✔ Applied:

- All tables have atomic attributes.  
- No multivalued attributes exist.  
- ORDER_ITEM resolves the repeating group between ORDER and PRODUCT.

---

## 🧾 Step 2: Second Normal Form (2NF)

A relation is in 2NF if:
- It is in 1NF.  
- No partial dependency on a composite primary key.

### ✔ Applied:

- ORDER_ITEM has a composite key (order_id, product_id).  
- Non-key attributes (quantity, subtotal) depend on the full key.  
- No partial dependency exists.

---

## 🧾 Step 3: Third Normal Form (3NF)

A relation is in 3NF if:
- It is in 2NF.  
- No transitive dependency exists.

---

## 🚨 Problem in ORDER Table (Before Normalization)

ORDER(  
 id, order_date, total_amount, status,  
 shipment_date, delivery_date, shipment_status,  
 payment_id, payment_amount, payment_method,  
 customer_id  
)

### ❌ Issues:

- **Transitive dependency**:  
  payment_id → (payment_amount, payment_method)

- **Another transitive dependency**:  
  shipment_id → (shipment_date, delivery_date, shipment_status)

- payment_id and shipment_id are **candidate keys** for separate entities.

---

## ✅ Decomposition to Achieve 3NF

### 🧾 ORDER

ORDER(  
 id PRIMARY KEY,  
 order_date,  
 total_amount,  
 status,  
 customer_id FOREIGN KEY → CUSTOMER(id)  
)

---

### 💳 PAYMENT

PAYMENT(  
 payment_id PRIMARY KEY,  
 amount,  
 payment_method,  
 order_id FOREIGN KEY → ORDER(id)  
)

---

### 🚚 SHIPMENT

SHIPMENT(  
 shipment_id PRIMARY KEY,  
 shipment_date,  
 delivery_date,  
 shipment_status,  
 order_id FOREIGN KEY → ORDER(id)  
)

---

## 🎯 Final Result

- All tables are now in **Third Normal Form (3NF)**.  
- No redundancy or transitive dependencies remain.  
- Data integrity and consistency are improved.  

---