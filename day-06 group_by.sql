select*from customers;
select*from departments;
select*from employees;
select*from order_items;
select*from orders;
select*from products;

----DAY-5--

-- Module 1: Aggregate functions (Q1–Q4)
-- 1. Find the total number of employees in the company.
	select count(emp_id) as total_emp
	from employees;
	
-- 2. Calculate the total salary expense of all employees.
	select sum(salary) as total_salary
	from employees;
	
-- 3. Find the average, minimum and maximum salary of employees in sales exceutive.
	select 
	avg(salary) as avg_salary,
	max(salary) as max_salary,
	min(salary) as min_salary
	from employees;

-- 4. Find the total number of products, average product price and highest product price.
	select
	count(product_name) as total_products,
	avg(price) as avg_pirce,
	max (price) as max_price
	from products;
	
-- Module 2: GROUP BY – Single column (Q5–Q8)
-- 5. Find the number of employees in each department.
	select dept_id,
	count(emp_id) as no_of_emp
	from employees
	group by dept_id
	order by dept_id asc;
	
-- 6. Calculate the average salary for each department.
	select dept_id,
	avg(salary) as avg_salary
	from employees
	group by dept_id
	order by dept_id asc;
	
-- 7. Find the number of customers registered in each city.
	select city,
	count (signup_date) as register_wise
	from customers
	group by city;
	
-- 8. Find the number of products and average price for each product category.
	select category,
	count(product_id) as total_produdcts,
	avg (price) as avg_price
	from products
	group by category;
	
-- Module 3: GROUP BY – Multiple columns (Q9–Q12)
-- 9. Find the number of employees in each department for each job title.
	select dept_id,
		   job_title,
	count(emp_id) as total_emp
	from employees
	group by dept_id,job_title;
	
-- 10. Find the number of orders under each order status.
	select status,
	count(order_id) as total_order
	from orders
	group by status;
	
-- 11. Calculate the total quantity sold for each product.
	 select product_id,
	 sum(quantity) as total_quantity
	 from order_items
	 group by product_id
	 order  by product_id asc;
	 
-- 12. Find the number of orders for each customer, separated by order status.
	select customer_id,status,
	count(order_id) as total_order
	from orders
	group by status,customer_id
	ORDER BY customer_id asc , status;
	
-- Q13. Find the total salary paid to employees in each department, but consider only employees hired after 1 January 2022.
	select dept_id ,
	sum(salary) as total_salary 
	from employees
	where hire_date>'2022-01-01'
	group by dept_id;
-- Q14. Find the number of employees under each manager. Display the manager ID and employee count.
	select manager_id, 
	count (emp_id) as employee_count
	from employees
	group by manager_id;
	
-- Q15. Find the average salary of employees in each job title.
	select job_title ,
	avg(salary) as avg_salary
	from employees
	group by job_title;
	
-- Q16. Find the number of products available in each category.
	select category,
	count(product_name) as num_product
	from products
	group by category;
	
-- Q17. Calculate the total and average product price for each category.
	select category,
	avg(price) as avg_price,
	sum(price) as total_price
	from products
	group by category;
	
-- -Revised Q18–Q20: Multiple-column GROUP BY
-- Q18. Find the number of customers in each city for each signup year.
	select city,  extract(year from signup_date) AS signup_year,
	count(customer_name) as customers
	from customers
	group by city,signup_year;
	
-- Q19. Find the number of orders for each customer on each order status.
	select customer_id,status,
	count(order_id) as total_orders
	from orders
	group by customer_id,status
	order by customer_id asc;

-- Q20. Calculate the average salary and total number of employees for each department under each job title.
	select dept_id,job_title,
	avg(salary) as avg_salary,
	count(emp_id) as total_emp
	from employees
	group by dept_id,job_title
	order by dept_id asc;
