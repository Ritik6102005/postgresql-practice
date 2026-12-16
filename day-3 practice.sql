
select*from customers;
select*from departments;
select*from employees;
select*from order_items;
select*from orders;
select*from products;
   ----DAY 3 ----
-- 	Module 1 – Multiple conditions and logical combinations
-- Q1. Find employees who belong to department 1 or 2, have a salary above 75,000, and were hired after 1 January 2021.
    select concat(first_name,' ',last_name) as full_name,job_title,salary,hire_date
	from employees
	where dept_id =1 or dept_id =2 
	and salary > 75000 and hire_date>'2021-01-01';

-- Q2. Find customers from Ahmedabad, Surat or Vadodara who have provided an email address.
	select customer_name,email,city
	from customers
	where city in ( 'Ahmedabad','Surat','Vadodara')
	and email is not null;

-- Q3. Find products that belong to Electronics or Furniture, with prices between 2,000 and 20,000, excluding products priced exactly 5,000.
	select category,price
	from products 
	where category in ('Electronics' , 'Furniture')
	and price between 2000 and 20000
	and price<>5000;
	
-- Q4. Find orders that are either Delivered or Shipped, placed after 1 March 2024, but exclude orders placed after 1 January 2025.
	select order_id,status,order_date 
	from orders
	where status in ('Delivered','Shipped')
	and order_date >'2024-03-01'
	and order_date <> '2025-01-01';
	
-- Module 2 – NOT, exclusion and complex filtering
-- Q5. Find employees who are not in department 2 or 3 and have a salary above 60,000.
    select dept_id,concat(first_name,' ',last_name) as full_name,job_title,salary
	from employees
	where dept_id not in (2,3)
	and salary >60000;
	
-- Q6. Find customers who are not from Mumbai or Delhi and whose signup date is after 1 January 2023.
	select customer_name,city,signup_date
	from customers
	where city not in ('Mumbai','Delhi')
	and signup_date >'2023-01-01';
	
-- Q7. Find products that are not in Stationery or Electronics and have a price below 15,000.
	select category,price 
	from products
	where category not in ('Stationery','Electronics')
	and price <15000;
	
-- Q8. Find orders that are not Cancelled or Pending, but only include orders placed during 2024.
	select order_id,status,order_date 
	from orders
	where status not in('Cancelled','Pending')
	AND order_date BETWEEN '2024-01-01' AND '2024-12-31';
	
-- Module 3 – NULL handling and data quality
-- Q9. Find employees whose manager ID is NULL but whose department ID is not NULL.
	select dept_id,manager_id,concat(first_name,' ',last_name) as full_name,job_title,salary
	from employees
	where manager_id is null
	and dept_id is not null;

-- Q10. Find customers who have an email address but whose city is NULL.
	select customer_name,city,email,signup_date
	from customers
	where email is not null
	and city is null;  

-- Q11. Find employees whose salary is NULL or less than 50,000.
	select concat(first_name,' ',last_name) as full_name,job_title,salary
	from employees
	where salary is null
	or salary <50000;
	
-- Q12. Find customers whose email or city is missing.
	select customer_name,email
	from customers
	where city is null
	or email is null;


-- Module 4 – Subquery-style thinking with logical conditions

-- Q13. Find employees whose salary is greater than 80,000 and whose department ID is either 1, 2 or 3. Do not use IN.
	select dept_id,concat(first_name,' ',last_name) as full_name,job_title,salary
	from employees
	where dept_id between 1 and 3
	and salary >80000;
	
-- Q14. Find products priced below the average product price and belonging to Electronics or Furniture.
	SELECT 
    product_name, 
    category, 
    price
	FROM products
	WHERE price < (SELECT AVG(price) FROM products)
	AND category IN ('Electronics', 'Furniture');

-- Q15. Find orders that are Delivered and have an order ID greater than the average order ID.
select order_id,order_date,status
from orders
where order_id>(select avg (order_id) from orders)
and status ='Delivered';

-- Q16. Find customers who signed up before 1 January 2024 and are not from Ahmedabad, Surat or Mumbai.
	select customer_name,email
	from customers 
	where signup_date >'2024-01-01'
	and city not in ('Ahmedabad','Surat','Mumbai');
select*from employees;
-- Module 5 – Real-world business scenarios
-- Q17. Finance department: Find employees whose salary is between 50,000 and 100,000, excluding employees in department 3, and whose hire date is before 1 January 2023.
	select dept_id,concat(first_name,' ',last_name) as full_name,job_title,salary
	from employees
	where salary between 50000 and 100000
	and dept_id<>3
	and hire_date <'2023-01-01';
	
-- Q18. Sales analysis: Find orders that are Delivered or Shipped and whose customer ID is between 2 and 6.
	select order_id,status,order_date 
	from orders 
	where customer_id between 2 and 6
	and status in ('Delivered' , 'Shipped');
	
-- Q19. Inventory analysis: Find products that are either Electronics with a price above 5,000 or Furniture with a price above 10,000.
	select  product_name, 
    category, 
    price
	from products
	where (category='Electronics' and price>5000)
	or (category='Furniture' and price>10000);
	
-- Q20. Management reporting: Find employees who satisfy either of these conditions:
-- - Salary above 100,000 and department ID is 1 or 2.
-- - Salary above 80,000 and hire date is before 1 January 2020.

	select dept_id,concat(first_name,' ',last_name) as full_name,job_title,salary
	from employees
	where (salary>100000 and dept_id IN (1, 2))
	or (salary>80000 and hire_date <'2020-01-01');
	