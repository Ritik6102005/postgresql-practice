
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
select*from order_items;
select*from orders;
select*from products;


	-- day 2--
-- Module 1 – Basic WHERE conditionsQ1–Q5 
-- 1	Find all employees whose salary is greater than 100000.
	select concat(first_name,' ',last_name) as full_name, job_title ,salary 
	from employees
	where salary > 100000;
	
-- 2	Find employees whose salary is less than 70000.
		select concat(first_name,' ',last_name) as full_name, job_title ,salary 
	from employees
	where salary <70000;
	
-- 3	Find employees whose salary is exactly 120000.
	select concat(first_name,' ',last_name) as full_name, job_title ,salary 
	from employees
	where salary = 120000;
	
-- 4	Find all customers who belong to Mumbai.
	select customer_name,city
	from customers
	where city='Mumbai';
	
-- 5	Find all products belonging to the Electronics category.
	select product_name,category
	from products 
	where category ='Electronics';

-- Module 2 – Comparison operatorsQ6–Q10
-- 6	Find employees whose salary is greater than or equal to 90000.
	select concat(first_name,' ',last_name) as full_name, job_title ,salary 
	from employees
	where salary >=90000;
	
-- 7	Find employees whose salary is less than or equal to 60000.
	select concat(first_name,' ',last_name) as full_name, job_title ,salary 
	from employees
	where salary <=60000;
	
-- 8	Find products whose price is not equal to 2500 using !=.
	select product_name,price
	from products
	where price !=2500;
	
-- 9	Find orders whose status is not Cancelled using <>.
	select order_id,status 
	from orders
	where status <> 'Cancelled'
	order by order_id asc;
	
-- 10	Find customers whose city is not Mumbai.
	select customer_name,city
	from customers
	where city !='Mumbai';

-- Module 3 – Multiple filtering conditionsQ11–Q15
-- 11	Find employees belonging to department 2 and earning more than 100000.
	
	select d.dept_id,
	d.dept_name,
	e.emp_id,
	concat(e.first_name,' ',e.last_name) as full_name,
	e.salary
	from employees e
	inner join departments d
	on d.dept_id=e.dept_id
	where e.dept_id = 2 and e.salary > 100000;

	select dept_id,concat(first_name,' ',last_name) as full_name, job_title ,salary 
	from employees
	where dept_id = 2 and salary > 100000;
	
-- 12	Find employees hired after 1 January 2021.
	select*from employees;

	select concat(first_name,' ',last_name) as full_name,job_title
	from employees
	where hire_date >'2021-01-01';
	
-- 13	Find products costing more than 2000 and belonging to Furniture.
	select product_name,category,price
	from products 
	where price >2000 and category='Furniture';
	
-- 14	Find orders placed before 1 April 2024.
	select order_id ,status,order_date
	from orders
	where order_date < '2024-04-01';
	
-- 15	Find customers from Surat whose email is not NULL.
	select*from customers;

	select customer_name,city,email
	from customers
	where email is not  null and city ='Surat';

-- Module 4 – Industry-based filteringQ16–Q20.
-- 16	Find employees earning between 50000 and 100000 using comparison operators only (do not use BETWEEN).
	select concat(first_name,' ',last_name) as full_name,job_title,salary
	from employees
	where salary  >=50000 and salary  <=100000;
	
-- 17	Find employees in department 1 earning at least 60000.
	select  concat(first_name,' ',last_name) as full_name,job_title,salary
	from employees
	where  dept_id= 1 and salary >= 60000;
	
-- 18	Find all Delivered orders placed after 1 March 2024.
	select order_id ,status,order_date
	from orders
	where status ='Delivered'and order_date > '2024-03-01';

-- 19	Find products priced below 10000 but not belonging to Stationery.
	select product_name, category ,price
	from products 
	where price <10000 and category <>'Stationery';
	
-- 20	Find employees hired after 1 January 2020 whose salary is greater than 70000.

	select concat(first_name,' ',last_name) as full_name,job_title,salary,hire_date
	from employees
	where hire_date >'2020-01-01' and salary > 70000;