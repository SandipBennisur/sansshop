INSERT INTO customers (name, email, city, signup_date) VALUES
('Amit','amit1@gmail.com','Pune','2024-01-10'),
('Priya','priya2@gmail.com','Mumbai','2024-01-15'),
('Rahul','rahul3@gmail.com','Delhi','2024-02-05'),
('Sneha','sneha4@gmail.com','Nagpur','2024-02-12'),
('Rohan','rohan5@gmail.com','Hyderabad','2024-03-01'),
('Neha','neha6@gmail.com','Bangalore','2024-03-15'),
('Karan','karan7@gmail.com','Chennai','2024-04-01'),
('Anjali','anjali8@gmail.com','Jaipur','2024-04-18'),
('Vikas','vikas9@gmail.com','Kolkata','2024-05-05'),
('Pooja','pooja10@gmail.com','Surat','2024-05-20');

INSERT INTO products (product_name, price, stock, cartegory) VALUES
('Laptop',55000,15,'Electronics'),
('Mouse',700,100,'Electronics'),
('Keyboard',1200,80,'Electronics'),
('Mobile',22000,40,'Electronics'),
('Headphones',1800,60,'Accessories'),
('Smart Watch',3500,35,'Accessories'),
('Printer',9000,20,'Electronics'),
('USB Drive',600,120,'Accessories'),
('Monitor',15000,25,'Electronics'),
('Speaker',2500,50,'Accessories');

INSERT INTO orders (customer_id, order_date, order_status) VALUES
(1,'2024-06-01','Delivered'),
(2,'2024-06-02','Pending'),
(3,'2024-06-03','Shipped'),
(4,'2024-06-04','Delivered'),
(5,'2024-06-05','Cancelled'),
(6,'2024-06-06','Delivered'),
(7,'2024-06-07','Pending'),
(8,'2024-06-08','Shipped'),
(9,'2024-06-09','Delivered'),
(10,'2024-06-10','Processing');

INSERT INTO order_items (order_id, product_id, quantity) VALUES
(1,1,1),
(2,4,2),
(3,2,3),
(4,3,1),
(5,5,2),
(6,6,1),
(7,8,5),
(8,10,2),
(9,9,1),
(10,7,1);

INSERT INTO payments (order_id, payment_mode, amount, payment_date) VALUES
(1,'Credit Card',55000,'2024-06-01'),
(2,'UPI',44000,'2024-06-02'),
(3,'Cash',2100,'2024-06-03'),
(4,'Debit Card',1200,'2024-06-04'),
(5,'UPI',3600,'2024-06-05'),
(6,'Net Banking',3500,'2024-06-06'),
(7,'UPI',3000,'2024-06-07'),
(8,'Credit Card',5000,'2024-06-08'),
(9,'Debit Card',15000,'2024-06-09'),
(10,'Cash',9000,'2024-06-10');

select sum(amount) as total_revenue from payments;
SELECT p.product_name,
       SUM(oi.quantity * p.price) AS revenue
FROM order_items oi
JOIN products p ON oi.product_id = p.product_id
JOIN orders o ON oi.order_id = o.orders_id
WHERE o.order_status = 'Delivered'
GROUP BY p.product_name
ORDER BY revenue DESC;
select c.customer_id,c.name,sum(p.amount) as total_spend from customers c join orders o on
c.customer_id=o.customer_id join payments p on o.orders_id=p.order_id where o.order_status='Delivered'group by c.customer_id; 







SELECT p.product_name,
       SUM(oi.quantity) AS total
FROM products p
INNER JOIN order_items oi
ON p.product_id = oi.product_id
GROUP BY p.product_name
ORDER BY total DESC;


