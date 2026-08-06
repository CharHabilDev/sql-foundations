INSERT INTO categories (name, description)
VALUES
('Electronics', 'Electronic devices'),
('Office', 'Office supplies'),
('Books', 'Books and magazines'),
('Home', 'Home products'),
('Sports', 'Sports equipment'),
('Clothing', 'Clothes and accessories'),
('Health', 'Health products'),
('Food', 'Food products');



INSERT INTO customers (firstname, lastname, email, city)
VALUES
('Alice', 'Martin', 'alice.martin@email.com', 'Brussels'),
('Bob', 'Dupont', 'bob.dupont@email.com', 'Antwerp'),
('Charlie', 'Bernard', 'charlie.bernard@email.com', 'Liège'),
('David', 'Thomas', 'david.thomas@email.com', 'Namur'),
('Emma', 'Petit', 'emma.petit@email.com', 'Ghent'),
('Lucas', 'Robert', 'lucas.robert@email.com', 'Charleroi'),
('Sarah', 'Richard', 'sarah.richard@email.com', 'Mons'),
('Nathan', 'Durand', 'nathan.durand@email.com', 'Brussels'),
('Olivia', 'Simon', 'olivia.simon@email.com', 'Liège'),
('Noah', 'Laurent', 'noah.laurent@email.com', NULL),
('Lina', 'Michel', 'lina.michel@email.com', 'Namur'),
('Ethan', 'Garcia', 'ethan.garcia@email.com', NULL),
('Chloe', 'Moreau', 'chloe.moreau@email.com', 'Ghent'),
('Adam', 'Leroy', 'adam.leroy@email.com', 'Antwerp'),
('Sofia', 'Roux', 'sofia.roux@email.com', 'Brussels');



INSERT INTO products (name, price, stock, category_id)
VALUES
('Laptop', 899.99, 25, 1),
('Wireless Mouse', 24.99, 80, 1),
('Mechanical Keyboard', 79.99, 35, 1),
('USB-C Hub', 39.90, 50, 1),
('Monitor 27"', 249.99, 15, 1),

('Notebook', 4.50, 200, 2),
('Ballpoint Pen', 1.20, 500, 2),
('Desk Lamp', 29.99, 40, 2),
('Office Chair', 179.99, 12, 2),

('SQL Fundamentals', 35.00, 60, 3),
('Python Basics', 42.50, 45, 3),
('Web Development', 39.90, 30, 3),
('Algorithms', 55.00, 18, 3),

('Coffee Maker', 89.90, 10, 4),
('Vacuum Cleaner', 159.99, 8, 4),
('Table Fan', 49.99, 22, 4),
('Kitchen Scale', 24.99, 35, 4),

('Football', 19.99, 70, 5),
('Tennis Racket', 99.90, 20, 5),
('Yoga Mat', 29.99, 55, 5),
('Dumbbells', 59.99, 18, 5),

('T-Shirt', 14.99, 120, 6),
('Jeans', 49.99, 40, 6),
('Sneakers', 89.99, 28, 6),

('Vitamin C', 12.50, 90, 7),
('Protein Powder', 45.00, 25, 7),
('First Aid Kit', 29.90, 16, 7),

('Chocolate', 3.50, 180, 8),
('Coffee Beans', 18.99, 65, 8),
('Olive Oil', 11.50, 75, 8);



INSERT INTO orders (customer_id, ordered_at, status)
VALUES
(1,'2026-01-05','Completed'),
(2,'2026-01-10','Completed'),
(3,'2026-01-14','Pending'),
(4,'2026-01-18','Completed'),
(5,'2026-01-22','Completed'),
(6,'2026-02-02','Completed'),
(7,'2026-02-05','Cancelled'),
(8,'2026-02-10','Completed'),
(9,'2026-02-14','Completed'),
(10,'2026-02-18','Pending'),
(11,'2026-03-01','Completed'),
(12,'2026-03-06','Completed'),
(13,'2026-03-10','Completed'),
(14,'2026-03-15','Completed'),
(15,'2026-03-20','Cancelled'),
(1,'2026-04-01','Completed'),
(3,'2026-04-08','Completed'),
(5,'2026-04-15','Pending'),
(7,'2026-04-20','Completed'),
(9,'2026-05-02','Completed'),
(11,'2026-05-10','Completed'),
(13,'2026-05-18','Completed'),
(15,'2026-06-01','Pending'),
(2,'2026-06-12','Completed'),
(6,'2026-06-20','Completed');



INSERT INTO order_items (order_id, product_id, quantity, unit_price)
VALUES
(1,1,1,899.99),
(1,2,2,24.99),
(1,6,5,4.50),

(2,10,1,35.00),
(2,11,1,42.50),
(2,7,10,1.20),

(3,14,1,89.90),
(3,17,2,24.99),

(4,18,3,19.99),
(4,20,2,29.99),
(4,22,4,14.99),

(5,24,1,89.99),
(5,29,3,18.99),
(5,30,2,11.50),

(6,2,1,24.99),
(6,3,1,79.99),
(6,4,2,39.90),

(7,15,1,159.99),
(7,16,1,49.99),

(8,25,2,12.50),
(8,26,1,45.00),
(8,27,1,29.90),

(9,21,2,59.99),
(9,19,1,99.90),

(10,8,1,29.99),
(10,9,1,179.99),

(11,12,2,39.90),
(11,13,1,55.00),
(11,28,5,3.50),

(12,23,2,49.99),
(12,24,1,89.99),
(12,22,3,14.99),

(13,18,2,19.99),
(13,20,1,29.99),
(13,21,2,59.99),

(14,1,1,899.99),
(14,5,1,249.99),

(15,6,8,4.50),
(15,7,20,1.20),

(16,29,4,18.99),
(16,30,2,11.50),
(16,28,10,3.50),

(17,11,2,42.50),
(17,10,1,35.00),
(17,13,1,55.00),

(18,25,3,12.50),
(18,27,1,29.90),

(19,14,1,89.90),
(19,16,2,49.99),
(19,17,1,24.99),

(20,2,2,24.99),
(20,3,1,79.99),
(20,5,1,249.99),

(21,18,4,19.99),
(21,20,2,29.99),

(22,22,5,14.99),
(22,23,2,49.99),
(22,24,1,89.99),

(23,26,2,45.00),
(23,27,1,29.90),

(24,12,1,39.90),
(24,13,1,55.00),
(24,11,2,42.50),

(25,1,1,899.99),
(25,29,2,18.99),
(25,30,4,11.50),
(25,28,6,3.50);