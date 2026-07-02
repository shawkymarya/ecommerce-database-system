-- STORES
INSERT INTO STORE VALUES
(1, 'Tech Store', 'Cairo', 'Nasr City', NULL),
(2, 'Fashion Hub', 'Alex', 'Smouha', NULL);

-- EMPLOYEES
INSERT INTO EMPLOYEE VALUES
(1, 'Ahmed Ali', 'Manager', 1),
(2, 'Sara Mohamed', 'Sales', 1),
(3, 'Omar Khaled', 'Manager', 2),
(4, 'Laila Hassan', 'Sales', 2);

-- Assign Managers
UPDATE STORE
SET manager_id = 1
WHERE id = 1;

UPDATE STORE
SET manager_id = 3
WHERE id = 2;

-- CUSTOMERS
INSERT INTO CUSTOMER VALUES
(1, 'Omar Hassan', 'omar@gmail.com', '0100000000', 'Giza'),
(2, 'Mona Ali', 'mona@gmail.com', '0111111111', 'Alex'),
(3, 'Youssef Ahmed', 'youssef@gmail.com', '0122222222', 'Cairo'),
(4, 'Nour Mostafa', 'nour@gmail.com', '0155555555', 'Tanta');

-- PRODUCTS
INSERT INTO PRODUCT VALUES
(1, 'Laptop', 15000, 10, 'Electronics', 1),
(2, 'Phone', 8000, 20, 'Electronics', 1),
(3, 'Headphones', 1200, 50, 'Accessories', 1),
(4, 'T-shirt', 300, 100, 'Clothing', 2),
(5, 'Jeans', 700, 60, 'Clothing', 2),
(6, 'Jacket', 1200, 40, 'Clothing', 2);

-- ORDERS
INSERT INTO `ORDER` VALUES
(1, '2026-01-01', 23000, 'Completed', 1),
(2, '2026-01-03', 9000, 'Pending', 2),
(3, '2026-01-05', 1000, 'Shipped', 3),
(4, '2026-01-07', 1500, 'Completed', 4);

-- PAYMENTS
INSERT INTO PAYMENT VALUES
(1, 23000, 'Credit Card', 1),
(2, 9000, 'Cash', 2),
(3, 1000, 'Visa', 3),
(4, 1500, 'Cash', 4);

-- SHIPMENTS
INSERT INTO SHIPMENT VALUES
(1, '2026-01-02', '2026-01-05', 'Delivered', 1),
(2, '2026-01-04', '2026-01-08', 'In Transit', 2),
(3, '2026-01-06', '2026-01-09', 'Shipped', 3),
(4, '2026-01-08', '2026-01-10', 'Delivered', 4);

-- ORDER ITEMS
INSERT INTO ORDER_ITEM VALUES
(1, 1, 1, 15000),
(1, 2, 1, 8000),
(2, 2, 1, 8000),
(2, 3, 1, 1000),
(3, 4, 2, 600),
(3, 5, 1, 700),
(4, 6, 1, 1200),
(4, 4, 1, 300);