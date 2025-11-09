-- END TO END 1. PROJECT: DATABASE CREATION and CONFIGURATION 



CREATE TABLE customers (
	customer_id SERIAL PRIMARY KEY,
	customer_name VARCHAR(50) NOT NULL,
	phone VARCHAR(15) NOT NULL,
	email VARCHAR(50)
);

SELECT * FROM customers c;

CREATE TABLE addresses (
	address_id SERIAL PRIMARY KEY ,
	customer_id INTEGER,
	street VARCHAR(30) NOT NULL ,
	city VARCHAR(20) NOT NULL,
	country VARCHAR(30),
	FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

SELECT * FROM addresses a;


CREATE TABLE orders (
	order_id SERIAL PRIMARY KEY,
	customer_id INTEGER,
	order_date DATE NOT NULL,
	total_amount NUMERIC(10,2),
	FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

SELECT * FROM orders o;

CREATE TABLE products (
	product_id SERIAL PRIMARY KEY, 
	product_name VARCHAR(50),
	cat_id INTEGER, 
	stock INTEGER, 
 	price NUMERIC(10,2),
	description TEXT, 
	FOREIGN KEY (cat_id) REFERENCES categories(cat_id)
);

SELECT * FROM products p;

CREATE TABLE categories (
	cat_id SERIAL PRIMARY KEY, 
	category_name VARCHAR(50)
);

SELECT * FROM categories c;

CREATE TABLE order_items (
	order_item_id SERIAL PRIMARY KEY, 
	order_id INTEGER, 
	product_id INTEGER, 
	quantity INTEGER,
	unit_price NUMERIC(10,2),
	FOREIGN KEY (order_id) REFERENCES orders(order_id),
	FOREIGN KEY (product_id) REFERENCES products(product_id)
);

SELECT * FROM order_items oi;

DROP TABLE IF EXISTS payments;
CREATE TABLE payments (
	payment_id SERIAL PRIMARY KEY,
	order_id INTEGER, 
	address_id INTEGER, 
	payment_amount NUMERIC(10,2),
	payment_date DATE, 
	payment_method VARCHAR(20),
	FOREIGN KEY (order_id) REFERENCES orders(order_id),
	FOREIGN KEY (address_id) REFERENCES addresses(address_id )
);

SELECT * FROM payments p 

INSERT INTO customers (customer_name, phone, email) VALUES
('Aylin Demir', '555-1010', 'aylin.demir@example.com'),
('Carlos Mendes', '555-2020', 'carlos.mendes@example.com'),
('Hiroshi Tanaka', '555-3030', 'hiroshi.tanaka@example.com'),
('Fatima Al-Zahra', '555-4040', 'fatima.alzahra@example.com');


INSERT INTO addresses (customer_id, street, city, country) VALUES
(1, 'Bagdat Street 45', 'Istanbul', 'Turkey'),
(2, 'Rua Augusta 120', 'Lisbon', 'Portugal'),
(3, 'Shinjuku 3-14', 'Tokyo', 'Japan'),
(4, 'Al Hamra Street 9', 'Doha', 'Qatar');


INSERT INTO orders (customer_id, order_date, total_amount) VALUES
(1, '2025-09-01', 241.00),
(2, '2025-09-05', 120.00),
(3, '2025-09-10', 800.00),
(4, '2025-09-12', 45.00);


INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES
(1, 1, 1, 150.00),   
(1, 2, 2, 45.50),    
(2, 5, 1, 350.00),  
(3, 9, 3, 15.00),    
(3, 10, 5, 5.00),   
(4, 11, 1, 45.00);   


INSERT INTO payments (order_id, payment_amount, payment_date, payment_method) VALUES
(1, 241.00, '2025-09-02', 'Credit Card'),
(2, 120.00, '2025-09-06', 'Cash'),
(3, 800.00, '2025-09-11', 'Bank Transfer'),
(4, 45.00, '2025-09-13', 'Credit Card');

INSERT INTO categories (category_name) VALUES
('Cosmetics'),
('Home & Living'),
('Books & Stationery');


INSERT INTO products (product_name, cat_id, stock, price, description) VALUES
('Perfume', 1, 100, 150.00, 'Long-lasting fragrance'),
('Lipstick', 1, 200, 45.50, 'Matte finish, various colors'),
('Shampoo', 1, 150, 30.00, 'For healthy and shiny hair'),
('Face Cream', 1, 120, 65.00, 'Moisturizing daily cream');


INSERT INTO products (product_name, cat_id, stock, price, description) VALUES
('Table', 2, 50, 350.00, 'Wooden dining table'),
('Chair', 2, 200, 120.00, 'Comfortable wooden chair'),
('Carpet', 2, 30, 500.00, 'Large decorative carpet'),
('Chandelier', 2, 20, 800.00, 'Modern ceiling chandelier');


INSERT INTO products (product_name, cat_id, stock, price, description) VALUES
('Notebook', 3, 300, 15.00, 'A5 lined notebook'),
('Pen', 3, 500, 5.00, 'Blue ink ballpoint pen'),
('Planner', 3, 100, 45.00, '2025 daily planner'),
('Color Pencils', 3, 150, 25.00, 'Set of 12 color pencils');


INSERT INTO products (product_name, cat_id, stock, price, description) VALUES
('Sunglasses', 1, 80, 220.00, 'Stylish UV protection'),
('Lamp', 2, 40, 180.00, 'Bedside reading lamp'),
('Eraser', 3, 250, 3.50, 'Soft eraser for pencils');


SELECT * FROM customers c;

SELECT * FROM addresses a;

SELECT * FROM categories c;

SELECT * FROM order_items oi;

SELECT * FROM orders o;

SELECT * FROM payments p;

SELECT * FROM products p;


-- Customer Orders, Amounts and Address Information Report

SELECT 
	c.customer_id ,
	c.customer_name,
	o.order_date ,
	o.total_amount ,
	a.street,
	a.city ,
	a.country 
FROM customers c 
JOIN orders o 
ON c.customer_id = o.customer_id 
JOIN addresses a 
ON a.customer_id = c.customer_id 


-- List of all products including unsold ones (LEFT JOIN)

SELECT 
	p.product_id, 
	p.product_name, 
	oi.quantity, 
	oi.unit_price
FROM products p
LEFT JOIN order_items oi 
ON p.product_id = oi.product_id; 




-- List of all ordered items with their product details (RIGHT JOIN)

SELECT 
	p.product_id, 
	p.product_name, 
	oi.quantity, 
	oi.unit_price
FROM products p
RIGHT JOIN order_items oi 
ON p.product_id = oi.product_id; 


-- List of products with their categories (sorted by category)

SELECT
	p.cat_id ,
	c.category_name ,
	p.product_name ,
	p.stock ,
	p.description 
FROM products p 
JOIN categories c 
ON c.cat_id =p.cat_id 
ORDER BY c.cat_id;



-- Customer payments and related orders report

SELECT 
	p.order_id ,
	p.payment_amount ,
	p.payment_date ,
	o.order_date ,
	o.total_amount ,
	p.payment_method 
FROM payments p 
JOIN orders o 
ON o.order_id = p.order_id 


-- Addresses and related payment information report

SELECT
	a.address_id ,
	a.street ,
	a.city ,
	a.country ,
	p.payment_amount ,
	p.payment_method 
FROM addresses a 
LEFT JOIN payments p
ON a.address_id = p.address_id
ORDER BY payment_amount DESC 

-- Orders with maximum unit price greater than 100 report

SELECT 
	oi.order_id ,
	MAX(oi.unit_price ) AS max_unit_price,
	oi.quantity ,
	o.order_date ,
	o.total_amount
FROM payments p 
JOIN orders o 
ON p.order_id = o.order_id
JOIN order_items oi 
ON o.order_id = oi.order_id
GROUP BY oi.order_id , oi.quantity , o.order_date , o.total_amount
HAVING MAX(oi.unit_price) > 100 





