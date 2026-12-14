CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(50) NOT NULL,
    location VARCHAR(50)
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100),
    dept_id INT REFERENCES departments(dept_id),
    manager_id INT REFERENCES employees(emp_id),
    job_title VARCHAR(50),
    salary NUMERIC(10,2),
    hire_date DATE
);

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    customer_name VARCHAR(80) NOT NULL,
    email VARCHAR(100),
    city VARCHAR(50),
    signup_date DATE
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    product_name VARCHAR(80) NOT NULL,
    category VARCHAR(50),
    price NUMERIC(10,2)
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INT REFERENCES customers(customer_id),
    order_date DATE,
    status VARCHAR(20)
);

CREATE TABLE order_items (
    item_id SERIAL PRIMARY KEY,
    order_id INT REFERENCES orders(order_id),
    product_id INT REFERENCES products(product_id),
    quantity INT,
    discount_pct NUMERIC(5,2) DEFAULT 0
);

INSERT INTO departments (dept_name, location)
VALUES
('Sales','Mumbai'),
('Engineering','Bengaluru'),
('HR','Delhi'),
('Finance','Mumbai'),
('Marketing','Surat');


-- Insert CEO first
INSERT INTO employees
(first_name,last_name,email,dept_id,manager_id,job_title,salary,hire_date)
VALUES
('Aarav','Mehta','aarav.mehta@corp.com',NULL,NULL,'CEO',300000,'2016-01-10');

-- Insert remaining employees
INSERT INTO employees
(first_name,last_name,email,dept_id,manager_id,job_title,salary,hire_date)
VALUES
('Priya','Shah','priya.shah@corp.com',1,1,'Sales Head',180000,'2018-06-15'),
('Rohan','Patel','rohan.patel@corp.com',1,2,'Sales Executive',60000,'2020-02-03'),
('Neha','Joshi','neha.joshi@corp.com',1,2,'Sales Executive',65000,'2021-09-20'),
('Kunal','Desai','kunal.desai@corp.com',2,1,'Engineering Manager',200000,'2017-04-11'),
('Sneha','Iyer','sneha.iyer@corp.com',2,5,'Data Analyst',90000,'2021-01-18'),
('Vikram','Rao','vikram.rao@corp.com',2,5,'Software Engineer',120000,'2019-11-05'),
('Ananya','Nair','ananya.nair@corp.com',2,5,'Software Engineer',120000,'2022-03-14'),
('Meera','Kapoor','meera.kapoor@corp.com',3,1,'HR Manager',110000,'2018-08-27'),
('Arjun','Singh',NULL,3,9,'HR Executive',50000,'2023-05-02'),
('Divya','Menon','divya.menon@corp.com',4,1,'Finance Manager',150000,'2019-02-25'),
('Rahul','Verma','rahul.verma@corp.com',4,11,'Accountant',70000,'2024-01-08');

INSERT INTO customers
(customer_name,email,city,signup_date)
VALUES
('Amit Sharma','amit@gmail.com','Mumbai','2023-01-15'),
('Pooja Reddy','pooja@yahoo.com','Hyderabad','2023-02-20'),
('Karan Malhotra','karan@gmail.com','Delhi','2023-03-05'),
('Sana Khan',NULL,'Surat','2023-04-18'),
('Ritu Agarwal','ritu@outlook.com','Mumbai','2023-06-30'),
('Manish Gupta','manish@gmail.com','Surat','2023-08-12'),
('Tina Dsouza','tina@yahoo.com','Pune','2024-01-09'),
('Yash Trivedi','yash@gmail.com','Ahmedabad','2024-02-25');

INSERT INTO products
(product_name,category,price)
VALUES
('Laptop','Electronics',55000),
('Smartphone','Electronics',30000),
('Headphones','Electronics',2500),
('Office Chair','Furniture',7500),
('Study Desk','Furniture',9000),
('Notebook Pack','Stationery',250),
('Ball Pen Box','Stationery',120),
('Standing Lamp','Furniture',3200);

INSERT INTO orders
(customer_id,order_date,status)
VALUES
(1,'2024-01-05','Delivered'),
(2,'2024-01-18','Delivered'),
(1,'2024-02-02','Delivered'),
(3,'2024-02-14','Cancelled'),
(4,'2024-02-28','Delivered'),
(5,'2024-03-10','Delivered'),
(2,'2024-03-22','Shipped'),
(6,'2024-04-03','Delivered'),
(1,'2024-04-19','Delivered'),
(3,'2024-05-07','Delivered'),
(5,'2024-05-21','Pending'),
(7,'2024-06-11','Delivered'),
(6,'2024-06-25','Cancelled'),
(2,'2024-07-09','Delivered'),
(4,'2024-07-30','Delivered');

INSERT INTO order_items
(order_id,product_id,quantity,discount_pct)
VALUES
(1,1,1,0),
(1,3,2,5),
(2,2,1,10),
(3,6,10,0),
(3,7,5,0),
(4,4,2,0),
(5,5,1,0),
(5,3,1,0),
(6,2,1,5),
(6,3,1,0),
(7,1,1,10),
(8,4,1,0),
(8,6,4,0),
(9,2,2,0),
(10,5,1,15),
(10,7,10,0),
(11,3,3,0),
(12,6,6,0),
(12,4,1,5),
(13,1,1,0),
(14,2,1,0),
(14,3,1,10),
(15,5,2,0),
(15,6,3,0);


-- for verify the expected rows --
SELECT 'departments' AS table_name, COUNT(*) AS total FROM departments
UNION ALL
SELECT 'employees', COUNT(*) FROM employees
UNION ALL
SELECT 'customers', COUNT(*) FROM customers
UNION ALL
SELECT 'products', COUNT(*) FROM products
UNION ALL
SELECT 'orders', COUNT(*) FROM orders
UNION ALL
SELECT 'order_items', COUNT(*) FROM order_items;

select*from customers;
select*from departments;
select*from employees;
select*from order_iteam;
select*from orders;
select*from products;


-- Module 1 – SELECT statements

-- Q1. Display all columns and records from the employees table.
	select*from employees;

-- Q2. Display only first_name, last_name and salary from employees.
	select first_name,last_name,salary
	from employees;

-- Q3. Display product_name and price from products.
	select product_name,price 
	from products;

-- Q4. Display customer_name, city and email from customers.
	select customer_name,city,email
	from customers;
	
-- Q5. Display order_id, customer_id, order_date and status from orders.
	select  order_id, customer_id, order_date,status 
	from orders;

-- Module 2 – SELECT with practical requirements

-- Q6. Display employee names and their job titles.
	select CONCAT(first_name,' ',last_name),job_title
	from employees;

-- Q7. Display all department names and their locations.
	select dept_name,location
	from departments;

-- Q8. Display product names and category.
	select product_name,category
	from products;

-- Q9. Display order_id, product_id and quantity from order_items.
	select order_id,product_id,quantity 
	from order_items;
	
-- Q10. Display employee names, email addresses and hire dates.
	select concat(first_name,' ',last_name),email,hire_date
	from employees;

	
-- Module 3 – INSERT statements

-- Q11. Insert a new department:
-- - Department: Operations
-- - Location: Ahmedabad

insert into departments (dept_name, location)
values
('Operations','Ahmedabad');

-- Q12. Insert a new customer:
-- - Name: Raj Patel
-- - Email: raj@gmail.com
-- - City: Vadodara
-- - Signup date: 2024-08-15
  insert into  customers (customer_name,email,city,signup_date) values
  ('Raj Patel','raj@gail.com','Vadodara','2024-08-15');
  
-- Q13. Insert a new product:
-- - Product: Wireless Mouse
-- - Category: Electronics
-- - Price: 800
	insert into products(product_name,category,price)
values
('Wireless Mouse','Electronics',800);


-- Module 4 – UPDATE and DELETE

-- Q14. Update the price of Wireless Mouse from 800 to 950.
	update products
	set price=950
	where product_name='Wireless Mouse';
	
-- Q15. Increase Rahul Verma's salary to 75000.
	update employees
	set salary=75000
	where first_name='Rahul';

-- Q16. Change Raj Patel's city from Vadodara to Surat.
	update customers  
	set city='Surat'
	where customer_name='Raj Patel';
	
-- Q17. Change order ID 7 status from Shipped to Delivered.
	update orders
	set status ='Delivered'
	where order_id=7;



-- Q18. Delete the Wireless Mouse product.

delete from products
where product_name='Wireless Mouse';

-- Hint: First check whether it is referenced in order_items.
-- Module 5 – DISTINCT

-- Q19. Display all unique job titles from employees.

	select distinct job_title
	from employees;
	
-- Q20. Display all unique cities from customers.

	select distinct city
	from customers;