# 🛒 E-commerce System

Prepare an E-R diagram for an E-commerce System. The following describes the system:

---

## 📌 System Description

• The system includes a number of online stores.  
Attributes of store include **id** and **name**.  
Each store has a location that consists of **City** and **Address**.  
Each store can have many products, customers, and employees.

---

• Each store contains a number of products.  
Attributes of product include **id, name, price, stock_quantity, and category**.  
Each product must belong to one (and only one) store, while a store can have many products.

---

• The system stores information about customers.  
Attributes of customer include **id, name, email, phone, and address**.  
A customer can place one or more orders, and each order is made by one (and only one) customer.

---

• Each order is made by a customer.  
Attributes of order include **id, order_date, total_amount, and status**.  
Each order is associated with one customer, but a customer can have many orders.

---

• Each order can contain one or more products, and each product can be included in many orders.  
This relationship has attributes **quantity** and **subtotal**.

---

• Each order generates a payment.  
Attributes of payment include **id, amount, payment_date, and payment_method**.  
Each payment is associated with one order, and each order has one payment.

---

• The system handles shipping for orders.  
Attributes of shipment include **id, shipment_date, delivery_date, and status**.  
Each shipment is associated with one order, and each order has one shipment.

---

• Each store employs a number of employees.  
Attributes of employee include **id, name, and role**.  
Each employee must work in one store, while a store must have many employees.

---

• For each store, there is exactly one employee assigned as a manager.  
A manager manages only one store and cannot manage multiple stores at the same time.

---