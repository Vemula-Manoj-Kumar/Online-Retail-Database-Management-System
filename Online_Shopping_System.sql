create database Online_Shopping_System;
use Online_Shopping_System; 
create table users (user_id int primary key, name varchar(100), email varchar(150) unique, password varchar(100),
address varchar(200), phone_number bigint, date_joined date);
create table roles (role_id int primary key, role_name varchar(50));
create table user_roles (user_role_id int primary key auto_increment,user_id int, role_id int,
    foreign key (user_id) references users(user_id), foreign key (role_id) references roles(role_id));
create table categories (category_id int primary key, category_name varchar(100),description varchar(200));
create table suppliers (supplier_id int primary key auto_increment, supplier_name varchar(100),
contact_email varchar(150) unique, contact_phone bigint,address varchar(200));
create table products (product_id int primary key,category_id int, supplier_id int,product_name varchar(100),
description varchar(200), price decimal(10,2), stock_quantity int,
foreign key (category_id) references categories(category_id),foreign key (supplier_id) references suppliers(supplier_id));
create table orders (order_id int primary key auto_increment,user_id int, order_date date, total_amount decimal(10,2),order_status varchar(50),
foreign key (user_id) references users(user_id));
create table order_details (order_detail_id int primary key auto_increment,order_id int,product_id int,quantity int,
price_at_purchase decimal(10,2),foreign key (order_id) references orders(order_id),
foreign key (product_id) references products(product_id));
create table payments (payment_id int primary key auto_increment,order_id int,payment_method varchar(50),
payment_date date,amount_paid decimal(10,2),payment_status varchar(50),foreign key (order_id) references orders(order_id));
create table reviews (review_id int primary key auto_increment,user_id int,product_id int,rating int,
comment varchar(300),review_date date,foreign key (user_id) references users(user_id),foreign key (product_id) references products(product_id));

show tables from Online_Shopping_System;

-- users table 
INSERT INTO users (user_id, name, email, password, address, phone_number, 
date_joined) VALUES 
(1,'Ravi Kumar','ravi.kumar@example.com','pass123','Hyderabad,Telangana','9876543210','2023-01-12'), 
(2,'Anjali Sharma','anjali.sharma@example.com','pass123','Delhi','9123456789','2023-02-14'), 
(3,'Arun Nair','arun.nair@example.com','pass123','Kochi, Kerala','9912345678','2023-03-05'), 
(4,'Priya Reddy','priya.reddy@example.com','pass123','Chennai,TN','9812345678','2023-04-20'), 
(5,'Suresh Patil','suresh.patil@example.com','pass123','Mumbai,MH','9712345678','2023-05-10'), 
(6,'Deepak Singh','deepak.singh@example.com','pass123','Lucknow,UP','9612345678','2023-06-15'), 
(7,'Meena Joshi','meena.joshi@example.com','pass123','Jaipur,RJ','9512345678','2023-07-12'), 
(8,'Harshita Yadav','harshita.yadav@example.com','pass123','Bhopal,MP','9412345678','2023-08-08'), 
(9,'Karthik Iyer','karthik.iyer@example.com','pass123','Pune,MH','9312345678','2023-09-11'), 
(10,'Manoj Gupta','manoj.gupta@example.com','pass123','Varanasi,UP','9212345678','2023-10-19'), 
(11,'Sneha Kulkarni','sneha.kulkarni@example.com','pass123','Nagpur,MH','9112345678','2023-11-01'), 
(12,'Rahul Mehta','rahul.mehta@example.com','pass123','Ahmedabad,GJ','9012345678','2023-12-20'), 
(13,'Vikas Raj','vikas.raj@example.com','pass123','Patna,BR','9901234567','2024-01-15'), 
(14,'Shalini Devi','shalini.devi@example.com','pass123','Ranchi,JH','9890123456','2024-02-11'), 
(15,'Ajay Deshmukh','ajay.deshmukh@example.com','pass123','Nashik,MH','9790123456','2024-03-07'), 
(16,'Neha Kapoor','neha.kapoor@example.com','pass123','Chandigarh','9690123456','2024-04-04'),
(17,'Ramesh Choudhary','ramesh.choudhary@example.com','pass123','Jodhpur, RJ','9590123456','2024-05-12'), 
(18,'Lakshmi Menon','lakshmi.menon@example.com','pass123','Kozhikode,KL','9490123456','2024-06-09'), 
(19,'Vivek Pandey','vivek.pandey@example.com','pass123','Kanpur,UP','9390123456','2024-07-21'), 
(20,'Divya Jain','divya.jain@example.com','pass123','Indore,MP','9290123456','2024-08-17'), 
(21,'Sunil Verma','sunil.verma@example.com','pass123','Surat,GJ','9190123456','2024-09-12'), 
(22,'Pooja Mishra','pooja.mishra@example.com','pass123','Bengaluru,KA','9090123456','2024-09-25'), 
(23,'Rajesh Ghosh','rajesh.ghosh@example.com','pass123','Kolkata,WB','9990123456','2024-10-10'), 
(24,'Seema Das','seema.das@example.com','pass123','Guwahati,AS','9899123456','2024-11-05'), 
(25,'Arvind Rao','arvind.rao@example.com','pass123','Mysuru,KA','9799123456','2024-12-01'); 
select * from users; 
-- UPDATE 
UPDATE users SET phone_number='9000000000' WHERE user_id=1; 
UPDATE users SET address='Hyderabad City, Telangana' WHERE user_id=1;
 -- MODIFY 
ALTER TABLE users MODIFY phone_number VARCHAR(15); 
ALTER TABLE users ADD COLUMN age INT; 



-- roles table 
INSERT INTO roles (role_id, role_name) VALUES 
(1,'Admin'),(2,'Customer'),(3,'Seller'),(4,'Support'),(5,'Delivery'), 
(6,'Manager'),(7,'Accountant'),(8,'Technician'),(9,'Marketing'),(10,'HR'), 
(11,'Supervisor'),(12,'Assistant'),(13,'Inventory'),(14,'Cashier'),(15,'Courier'), 
(16,'Security'),(17,'Auditor'),(18,'Developer'),(19,'Analyst'),(20,'Designer'), 
(21,'Consultant'),(22,'Operator'),(23,'Cleaner'),(24,'Trainer'),(25,'Receptionist'); 
select * from roles;
 -- UPDATE 
UPDATE roles SET role_name='End Customer' WHERE role_id=2; 
UPDATE roles SET role_name='Store Manager' WHERE role_id=6; 
-- MODIFY 
ALTER TABLE roles MODIFY role_name VARCHAR(80);




 -- user_roles table 
INSERT INTO user_roles (user_role_id, user_id, role_id) VALUES 
(1,1,1),(2,2,2),(3,3,2),(4,4,3),(5,5,2),(6,6,2),(7,7,3),(8,8,4),(9,9,5),(10,10,2), 
(11,11,2),(12,12,3),(13,13,2),(14,14,5),(15,15,6),(16,16,2),(17,17,2),(18,18,7),(19,19,2),(20,20,2), 
(21,21,2),(22,22,3),(23,23,2),(24,24,2),(25,25,4); 
Select * from user_roles;
-- UPDATE 
UPDATE user_roles SET role_id=3 WHERE user_role_id=2; 
UPDATE user_roles SET role_id=5 WHERE user_role_id=4;
-- MODIFY 
ALTER TABLE user_roles MODIFY role_id INT NOT NULL; 





-- categories table 
INSERT INTO categories (category_id, category_name, description) VALUES 
(1,'Electronics','Phones, Laptops, Accessories'), 
(2,'Clothing','Men and Women Clothes'), 
(3,'Groceries','Daily Needs'), 
(4,'Furniture','Home & Office Furniture'), 
(5,'Books','Educational & Novels'), 
(6,'Sports','Sports Items'), 
(7,'Toys','Children Toys'), 
(8,'Beauty','Cosmetics & Personal Care'), 
(9,'Jewelry','Gold & Silver'), 
(10,'Footwear','Shoes & Sandals'), 
(11,'Bags','Travel & Handbags'), 
(12,'Appliances','Home Appliances'), 
(13,'Stationery','Office & School Supplies'), 
(14,'Medicines','Pharmaceuticals'), 
(15,'Garden','Plants & Tools'), 
(16,'Music','Instruments'), 
(17,'Fitness','Gym Equipment'), 
(18,'Cameras','DSLR & Accessories'), 
(19,'Watches','Wrist Watches'), 
(20,'Decor','Home Decor'), 
(21,'Mobile','Smartphones'), 
(22,'Kitchen','Utensils & Cookware'), 
(23,'Software','Applications'), 
(24,'Automobile','Car & Bike Accessories'), 
(25,'Gift Items','Special Occasion Gifts'); 
select * from categories;
 -- UPDATE 
UPDATE categories SET description='All Electronic Items' WHERE 
category_id=1; 
UPDATE categories SET description='Educational Books' WHERE 
category_id=5; 
-- MODIFY 
ALTER TABLE categories MODIFY description VARCHAR(300);





 -- suppliers table 
INSERT INTO suppliers (supplier_id, supplier_name, contact_email, contact_phone, address) VALUES 
(1,'Tata Electronics','tata@sup.com','9123456780','Mumbai, MH'), 
(2,'Reliance Digital','reliance@sup.com','9123456781','Hyderabad, TS'), 
(3,'Flipkart Sellers','flipkart@sup.com','9123456782','Bengaluru, KA'), 
(4,'Amazon India','amazon@sup.com','9123456783','Delhi'), 
(5,'Big Bazaar','bigbazaar@sup.com','9123456784','Kolkata, WB'), 
(6,'DMart','dmart@sup.com','9123456785','Pune, MH'), 
(7,'Lifestyle','lifestyle@sup.com','9123456786','Chennai, TN'), 
(8,'Croma','croma@sup.com','9123456787','Ahmedabad, GJ'), 
(9,'Sony India','sony@sup.com','9123456788','Delhi'), 
(10,'Samsung India','samsung@sup.com','9123456789','Noida, UP'), 
(11,'LG India','lg@sup.com','9123456790','Chandigarh'), 
(12,'Mi India','mi@sup.com','9123456791','Bengaluru'), 
(13,'Boat Lifestyle','boat@sup.com','9123456792','Gurgaon'), 
(14,'Nike India','nike@sup.com','9123456793','Delhi'), 
(15,'Adidas India','adidas@sup.com','9123456794','Mumbai'), 
(16,'Bata India','bata@sup.com','9123456795','Lucknow, UP'), 
(17,'Raymond','raymond@sup.com','9123456796','Nagpur, MH'), 
(18,'Patanjali','patanjali@sup.com','9123456797','Haridwar, UK'), 
(19,'Haldiram','haldiram@sup.com','9123456798','Nagpur, MH'), 
(20,'Amul','amul@sup.com','9123456799','Anand, GJ'), 
(21,'Nestle India','nestle@sup.com','9123456700','Delhi'), 
(22,'Parle','parle@sup.com','9123456701','Mumbai'), 
(23,'ITC Limited','itc@sup.com','9123456702','Kolkata'), 
(24,'Godrej','godrej@sup.com','9123456703','Mumbai'), 
(25,'Dabur','dabur@sup.com','9123456704','Ghaziabad, UP'); 
select * from suppliers;
-- UPDATE 
UPDATE suppliers SET contact_phone='9001111111' WHERE supplier_id=1; 
UPDATE suppliers SET address='Mumbai City, MH' WHERE supplier_id=1; 
-- MODIFY 
ALTER TABLE suppliers MODIFY supplier_name VARCHAR(120); 





--  products table 
INSERT INTO products (product_id, category_id, supplier_id, product_name, description, price, stock_quantity) VALUES 
(1,1,1,'iPhone 14','Apple smartphone',70000,50), 
(2,1,2,'Samsung Galaxy S22','Samsung smartphone',65000,40), 
(3,1,3,'Redmi Note 12','Xiaomi smartphone',20000,100), 
(4,2,14,'Nike T-Shirt','Sportswear T-shirt',1500,200), 
(5,2,15,'Adidas Shoes','Running shoes',4000,150), 
(6,2,16,'Bata Sandals','Casual Sandals',900,300), 
(7,3,20,'Amul Milk 1L','Dairy Product',60,500), 
(8,3,19,'Haldiram Sweets','Indian Sweets Box',300,250), 
(9,3,18,'Patanjali Ghee','Organic Ghee',450,180), 
(10,4,24,'Godrej Sofa','Living Room Sofa',25000,30), 
(11,4,17,'Raymond Chair','Office Chair',7000,40), 
(12,5,23,'ITC Books','School Textbooks',500,600), 
(13,5,4,'Amazon Kindle','E-Book Reader',9000,50), 
(14,6,14,'Nike Football','Sports Football',1200,70), 
(15,6,15,'Adidas Bat','Cricket Bat',2500,90), 
(16,7,13,'Boat Toy Car','Electronic Toy Car',800,120), 
(17,8,18,'Patanjali Face Cream','Ayurvedic Cream',150,300), 
(18,9,24,'Gold Chain','Jewelry',50000,15), 
(19,10,16,'Bata Formal Shoes','Formal Shoes',2000,200), 
(20,11,22,'Parle Bag','School Bag',700,150), 
(21,12,6,'DMart Mixer Grinder','Kitchen Appliance',3500,100), 
(22,13,23,'ITC Pen','Ball Pen',15,1000), 
(23,14,18,'Patanjali Medicine','Ayurvedic Tablets',250,400), 
(24,15,19,'Haldiram Plant Pot','Decor Plant Pot',600,80), 
(25,16,9,'Sony Guitar','Musical Instrument',15000,20); 
select * from products; 
-- UPDATE 
UPDATE products SET price=75000 WHERE product_id=1; 
UPDATE products SET stock_quantity=60 WHERE product_id=2; 
-- MODIFY 
ALTER TABLE products MODIFY product_name VARCHAR(150); 





-- orders table 
INSERT INTO orders (order_id, user_id, order_date, total_amount, order_status) VALUES 
(1,1,'2023-05-01',70500,'Delivered'), 
(2,2,'2023-05-02',66000,'Delivered'), 
(3,3,'2023-05-03',20000,'Shipped'), 
(4,4,'2023-05-04',1500,'Delivered'), 
(5,5,'2023-05-05',4000,'Pending'), 
(6,6,'2023-05-06',900,'Delivered'), 
(7,7,'2023-05-07',60,'Delivered'), 
(8,8,'2023-05-08',300,'Shipped'), 
(9,9,'2023-05-09',450,'Delivered'), 
(10,10,'2023-05-10',25000,'Delivered'), 
(11,11,'2023-05-11',7000,'Pending'), 
(12,12,'2023-05-12',500,'Delivered'), 
(13,13,'2023-05-13',9000,'Shipped'), 
(14,14,'2023-05-14',1200,'Delivered'), 
(15,15,'2023-05-15',2500,'Delivered'), 
(16,16,'2023-05-16',800,'Delivered'), 
(17,17,'2023-05-17',150,'Delivered'), 
(18,18,'2023-05-18',50000,'Pending'), 
(19,19,'2023-05-19',2000,'Delivered'), 
(20,20,'2023-05-20',700,'Shipped'), 
(21,21,'2023-05-21',3500,'Delivered'), 
(22,22,'2023-05-22',15,'Delivered'), 
(23,23,'2023-05-23',250,'Delivered'), 
(24,24,'2023-05-24',600,'Pending'), 
(25,25,'2023-05-25',15000,'Shipped'); 
select * from orders; 
-- UPDATE 
UPDATE orders SET order_status='Returned' WHERE order_id=5; 
UPDATE orders SET total_amount=75000 WHERE order_id=1; 
-- MODIFY 
ALTER TABLE orders MODIFY order_status VARCHAR(100); 






-- orders_details table 
INSERT INTO order_details (order_detail_id, order_id, product_id, quantity, price_at_purchase) VALUES 
(1,1,1,1,70000), 
(2,1,7,1,500), 
(3,2,2,1,65000), 
(4,3,3,1,20000), 
(5,4,4,1,1500), 
(6,5,5,1,4000), 
(7,6,6,1,900), 
(8,7,7,1,60), 
(9,8,8,1,300), 
(10,9,9,1,450), 
(11,10,10,1,25000), 
(12,11,11,1,7000), 
(13,12,12,1,500), 
(14,13,13,1,9000), 
(15,14,14,1,1200), 
(16,15,15,1,2500), 
(17,16,16,1,800), 
(18,17,17,1,150), 
(19,18,18,1,50000), 
(20,19,19,1,2000), 
(21,20,20,1,700), 
(22,21,21,1,3500), 
(23,22,22,1,15), 
(24,23,23,1,250), 
(25,24,24,1,600); 
select * from order_details; 
-- UPDATE 
UPDATE order_details SET quantity=2 WHERE order_detail_id=3; 
UPDATE order_details SET price_at_purchase=75000 WHERE order_detail_id=1; 
-- MODIFY 
ALTER TABLE order_details MODIFY price_at_purchase DECIMAL(12,2); 





-- payments table 
INSERT INTO payments (payment_id, order_id, payment_method, payment_date, amount_paid, payment_status) VALUES 
(1,1,'Credit Card','2023-05-01',70500,'Paid'), 
(2,2,'UPI','2023-05-02',66000,'Paid'), 
(3,3,'Cash','2023-05-03',20000,'Paid'), 
(4,4,'UPI','2023-05-04',1500,'Paid'), 
(5,5,'Credit Card','2023-05-05',4000,'Failed'), 
(6,6,'Cash','2023-05-06',900,'Paid'), 
(7,7,'UPI','2023-05-07',60,'Paid'), 
(8,8,'Credit Card','2023-05-08',300,'Paid'), 
(9,9,'UPI','2023-05-09',450,'Paid'), 
(10,10,'Credit Card','2023-05-10',25000,'Paid'), 
(11,11,'Cash','2023-05-11',7000,'Pending'), 
(12,12,'UPI','2023-05-12',500,'Paid'), 
(13,13,'Credit Card','2023-05-13',9000,'Paid'), 
(14,14,'UPI','2023-05-14',1200,'Paid'), 
(15,15,'Cash','2023-05-15',2500,'Paid'), 
(16,16,'UPI','2023-05-16',800,'Paid'), 
(17,17,'Credit Card','2023-05-17',150,'Paid'), 
(18,18,'Credit Card','2023-05-18',50000,'Pending'), 
(19,19,'Cash','2023-05-19',2000,'Paid'), 
(20,20,'UPI','2023-05-20',700,'Paid'), 
(21,21,'Credit Card','2023-05-21',3500,'Paid'), 
(22,22,'Cash','2023-05-22',15,'Paid'), 
(23,23,'UPI','2023-05-23',250,'Paid'), 
(24,24,'Credit Card','2023-05-24',600,'Failed'), 
(25,25,'UPI','2023-05-25',15000,'Paid'); 
select * from payments;
 -- UPDATE 
UPDATE payments SET payment_status='Refunded' WHERE payment_id=5; 
UPDATE payments SET payment_method='Net Banking' WHERE payment_id=18; 
-- MODIFY 
ALTER TABLE payments MODIFY payment_method VARCHAR(80); 




-- reviews table 
INSERT INTO reviews (review_id, user_id, product_id, rating, comment, review_date) VALUES 
(1,1,1,5,'Excellent iPhone','2023-06-01'), 
(2,2,2,4,'Good Samsung phone','2023-06-02'), 
(3,3,3,4,'Worth the money','2023-06-03'), 
(4,4,4,5,'Nice quality T-shirt','2023-06-04'), 
(5,5,5,4,'Comfortable shoes','2023-06-05'), 
(6,6,6,3,'Average sandals','2023-06-06'), 
(7,7,7,5,'Fresh milk','2023-06-07'), 
(8,8,8,5,'Delicious sweets','2023-06-08'), 
(9,9,9,4,'Good ghee','2023-06-09'), 
(10,10,10,5,'Beautiful sofa','2023-06-10'), 
(11,11,11,4,'Comfortable chair','2023-06-11'), 
(12,12,12,5,'Useful textbooks','2023-06-12'), 
(13,13,13,5,'Kindle is amazing','2023-06-13'), 
(14,14,14,4,'Good football','2023-06-14'), 
(15,15,15,5,'Bat is strong','2023-06-15'), 
(16,16,16,3,'Toy is okay','2023-06-16'), 
(17,17,17,5,'Best face cream','2023-06-17'), 
(18,18,18,5,'Jewelry is pure','2023-06-18'), 
(19,19,19,4,'Shoes are comfortable','2023-06-19'), 
(20,20,20,4,'Bag is durable','2023-06-20'), 
(21,21,21,5,'Grinder works well','2023-06-21'), 
(22,22,22,5,'Pen is smooth','2023-06-22'), 
(23,23,23,4,'Effective tablets','2023-06-23'), 
(24,24,24,4,'Plant pot is nice','2023-06-24'), 
(25,25,25,5,'Guitar has great sound','2023-06-25'); 
select * from reviews;
 -- UPDATE 
UPDATE reviews SET rating=3, comment='Average product' WHERE review_id=6; 
UPDATE reviews SET rating=5, comment='Perfect Purchase' WHERE review_id=18;
-- MODIFY 
ALTER TABLE reviews MODIFY comment VARCHAR(400);



-- Queries 
--  Get all users who joined after June 2023
SELECT name, date_joined 
FROM users 
WHERE date_joined > '2023-06-01';


--  Find products with stock less than 50
SELECT product_name, stock_quantity 
FROM products 
WHERE stock_quantity < 50;


-- Get all suppliers from Delhi
SELECT supplier_name, contact_email 
FROM suppliers 
WHERE address LIKE '%Delhi%';


-- List orders where status is “Pending”
SELECT order_id, total_amount 
FROM orders 
WHERE order_status = 'Pending';


-- Find reviews with rating = 5
SELECT user_id, product_id, rating, comment 
FROM reviews 
WHERE rating = 5;



-- JOINS

-- INNER JOIN
-- Products and Categories
SELECT p.product_name, c.category_name
FROM products p
INNER JOIN categories c ON p.category_id = c.category_id;


-- LEFT JOIN

-- Products and Reviews (all products with reviews if any)

SELECT p.product_name, r.rating
FROM products p
LEFT JOIN reviews r ON p.product_id = r.product_id;

-- RIGHT JOIN
-- User Roles and Roles (all roles, show assigned users if any)
SELECT ro.role_name, ur.user_id
FROM user_roles ur
RIGHT JOIN roles ro ON ur.role_id = ro.role_id;

-- FULL JOIN

-- Orders and Payments
SELECT o.order_id, p.payment_status
FROM orders o
LEFT JOIN payments p ON o.order_id = p.order_id
UNION
SELECT o.order_id, p.payment_status
FROM orders o
RIGHT JOIN payments p ON o.order_id = p.order_id;

-- CROSS JOIN

SELECT u.name, p.product_name
FROM users u
CROSS JOIN products p;


-- Views

-- High value orders
CREATE VIEW HighValueOrders AS
SELECT o.order_id, u.name, o.total_amount
FROM orders o
JOIN users u ON o.user_id = u.user_id
WHERE o.total_amount > 20000;

--  Pending payments

CREATE VIEW PendingPayments AS
SELECT u.name, p.amount_paid
FROM payments p
JOIN orders o ON p.order_id = o.order_id
JOIN users u ON o.user_id = u.user_id
WHERE p.payment_status = 'Pending';


-- Products with stock less than 100
CREATE VIEW LowStockProducts AS
SELECT product_name, stock_quantity
FROM products
WHERE stock_quantity < 100;

-- Customer reviews
CREATE VIEW CustomerReviews AS
SELECT u.name, p.product_name, r.rating, r.comment
FROM reviews r
JOIN users u ON r.user_id = u.user_id
JOIN products p ON r.product_id = p.product_id;

-- Orders with payment success
CREATE VIEW SuccessfulOrders AS
SELECT o.order_id, u.name, o.total_amount
FROM orders o
JOIN payments p ON o.order_id = p.order_id
JOIN users u ON o.user_id = u.user_id
WHERE p.payment_status = 'Paid';

-- Constraints

-- Primary Key (already exists)
ALTER TABLE categories ADD CONSTRAINT pk_category PRIMARY KEY (category_id);

-- Foreign Key
ALTER TABLE products 
ADD CONSTRAINT fk_category FOREIGN KEY (category_id) REFERENCES categories(category_id);

-- Unique
ALTER TABLE suppliers ADD CONSTRAINT uq_email UNIQUE (contact_email);

-- Check constraint
ALTER TABLE payments 
ADD CONSTRAINT chk_amount CHECK (amount_paid > 0);

-- Not Null
ALTER TABLE users MODIFY name VARCHAR(100) NOT NULL;

-- Indexes
-- Index on product name
CREATE INDEX idx_product_name ON products(product_name);

-- Index on category
CREATE INDEX idx_category ON products(category_id);

-- Index on order date
CREATE INDEX idx_order_date ON orders(order_date);

-- Index on review rating
CREATE INDEX idx_rating ON reviews(rating);

-- Index on supplier email
CREATE INDEX idx_email ON suppliers(contact_email);

-- Subqueries
-- Users who made the biggest order
SELECT name FROM users 
WHERE user_id IN (SELECT user_id FROM orders WHERE total_amount = (SELECT MAX(total_amount) FROM orders));

-- Products above average price
SELECT product_name, price 
FROM products 
WHERE price > (SELECT AVG(price) FROM products);

-- Orders with payment failed
SELECT order_id 
FROM orders 
WHERE order_id IN (SELECT order_id FROM payments WHERE payment_status = 'Failed');

-- Suppliers who supply expensive products (>50k)
SELECT supplier_name 
FROM suppliers 
WHERE supplier_id IN (SELECT supplier_id FROM products WHERE price > 50000);

-- Customers who gave 5-star reviews
SELECT name 
FROM users 
WHERE user_id IN (SELECT user_id FROM reviews WHERE rating = 5);

-- Aggregate Functions
-- Total revenue
SELECT SUM(total_amount) AS TotalRevenue FROM orders;

-- Average product price
SELECT AVG(price) AS AvgPrice FROM products;

-- Count total users
SELECT COUNT(*) AS TotalUsers FROM users;

-- Highest rating per product
SELECT product_id, MAX(rating) AS MaxRating FROM reviews GROUP BY product_id;


SELECT user_id, COUNT(order_id) AS TotalOrders FROM orders GROUP BY user_id;



 
