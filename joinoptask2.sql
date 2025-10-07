CREATE DATABASE joinoptask2

create  TABLE product (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100),
    category VARCHAR(50),
    price DECIMAL(10, 2)
);
INSERT INTO product (product_id, product_name, category, price) VALUES
(1, 'Laptop', 'Electronics', 1200.00),
(2, 'Smartphone', 'Electronics', 800.00),
(3, 'Desk Chair', 'Furniture', 150.00),
(4, 'Notebook', 'Stationery', 5.00),
(5, 'Pen', 'Stationery', 2.00);;

 SELECT * FROM product;
CREATE Table supplier (
    supplier_id INT PRIMARY KEY,
    supplier_name VARCHAR(100),
    contact_name VARCHAR(100),
    phone VARCHAR(15)
);
INSERT INTO supplier (supplier_id, supplier_name, contact_name, phone) VALUES
(1, 'Tech Supplies Co.', 'John Doe', '123-456-7890'),
(2, 'Office Essentials', 'Jane Smith', '987-654-3210'),
(3, 'Furniture World', 'Mike Johnson', '555-555-5555');;    
SELECT * FROM supplier;

--example 11
 SELECT * FROM product p
LEFT JOIN supplier s 
ON p.category = s.supplier_name
 

--example 12
 SELECT * FROM product p    
 right JOIN supplier s
ON p.category = s.supplier_name


--example 13
 SELECT * FROM product p
FULL  JOIN supplier s
ON p.category = s.supplier_name
WHERE p.price IS NULL OR s.contact_name = 'Jane Smith';

--example 14
 SELECT * FROM product p
LEFT JOIN supplier s
ON p.category = s.supplier_name
WHERE p.price < 50;

--example 15
 SELECT * FROM product p    
RIGHT JOIN supplier s
ON p.category = s.supplier_name
WHERE s.phone LIKE '555%';

--example 16
 SELECT * FROM product p
FULL  JOIN supplier s
ON p.category = s.supplier_name
WHERE p.product_name IS NULL OR s.supplier_name = 'Office Essentials';

--example 17
 SELECT p.product_name, s.supplier_name
FROM product p
LEFT JOIN supplier s
ON p.category = s.supplier_name
WHERE p.price BETWEEN 100 AND 1000;

--example 18
 SELECT p.product_name, s.supplier_name
FROM product p
RIGHT JOIN supplier s
ON p.category = s.supplier_name
WHERE s.contact_name LIKE 'J%';


