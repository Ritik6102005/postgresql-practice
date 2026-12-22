select*from customers;
select*from departments;
select*from employees;
select*from order_items;
select*from orders;
select*from products;


---- DAY-06 ----

-- Module 1 – Basic HAVING (Q1–Q5)
-- Q1. Find departments having more than 3 employees.
	select dept_id,
	count(emp_id) as total_emp
	from employees
	group by dept_id
	having count(emp_id) > 3;
	
-- Q2. Find job titles having at least 2 employees.
	select job_title,
	count (emp_id) as job_emp
	from employees
	group by job_title
	having  count(emp_id) >= 2;
	
-- Q3. Find product categories containing more than 2 products.
	select category,
	count(product_id) as total_products
	from products
	group by category
	having count(product_id) >2;
	
-- Q4. Find cities having more than 2 registered customers.
	select city,
	count(customer_id) as cus_id_city
	from customers
	group by city
	having count(customer_id)>2;
	
-- Q5. Find order statuses having at least 3 orders.
	select status,
	count(order_id) as total_order
	from orders
	group by status
	having count(order_id)>=3;
	
-- Module 2 – Intermediate HAVING (Q6–Q10)
-- Q6. Find departments where the average employee salary is greater than 50,000.
	select dept_id,
	avg(salary) as avg_emp_salary
	from employees
	group by dept_id
	having avg(salary) >50000
	order by dept_id asc;

-- Q7. Find departments where the total salary expense exceeds 150,000.
	select dept_id,
	sum(salary) as total_salary
	from employees
	group by dept_id
	having sum(salary)>150000
	order by dept_id asc;

-- Q8. Find product categories where the average product price is greater than 5,000.
	select category,
	avg (price) as avg_price_products
	from products
	group by category
	having avg(price) >5000;

-- Q9. Find customers who have placed more than 2 orders.
	select customer_id,
	count(order_id) as more_orders
	from orders
	group by customer_id
	having count(order_id) >2;

-- Q10. Find products whose total quantity sold is greater than 10.
	select product_id,
	sum(quantity) as total_sold
	from order_items
	group by product_id
	having sum(quantity)>10;
	
-- Module 3 – Advanced HAVING (Q11–Q15)
-- Q11. Find departments where the minimum employee salary is greater than 30,000.
	select dept_id,
	min(salary) as min_salary
	from employees
	group by dept_ID
	HAVING 	min(salary)>30000
	order by dept_id asc;
	
-- Q12. Find job titles where the maximum salary is greater than 80,000 and the average salary is greater than 50,000.
	select job_title,
       max(salary) as max_salary,
       avg(salary) as avg_salary
	from employees
	group by job_title
	having max(salary) > 80000
   and avg(salary) > 50000;

-- Q13. Find product categories where the total product price exceeds 20,000 and the number of products is greater than 2.
	select category,
	sum(price) as exceeds_price,
	count(product_id) as total_products 
	from products
	group by category
	having sum(price) >20000
	and count(product_id)>2;
	
-- Q14. Find customers who have placed at least 2 orders and whose earliest order date is before 1 January 2025.
	SELECT customer_id,
       COUNT(order_id) AS total_orders,
       MIN(order_date) AS earliest_order
	FROM orders
	GROUP BY customer_id
	HAVING COUNT(order_id) >= 2
   AND MIN(order_date) < '2025-01-01';
   
-- Q15. Find departments where more than 2 employees have salaries above 40,000.
	select dept_id,
	count(emp_id) as total_emp
	from employees
	where salary>40000
	group by dept_id
	having count(emp_id) >2;
	
-- Module 4 – Industry-level business scenarios (Q16–Q20)
-- These questions simulate reporting requirements you may encounter in finance, accounting, sales and operations.

-- Q16. Employee cost analysis
-- The HR department wants to identify departments with:
-- - Total salary expense above USD 150,000.
-- - Average employee salary above USD 40,000.
-- Find the qualifying departments.
	select dept_id,
	sum(salary) as total_salary,
	avg(salary) as avg_salary
	from employees
	group by dept_id
	having sum(salary)>150000
	and avg(salary)>40000
	order by dept_id;
	
-- Q17. Product performance analysis
-- The sales department wants to identify products that:
-- - Have sold more than 5 units.
-- - Have an average discount percentage above 5%.
-- Use the order_items table.
	select product_id,
	sum (quantity) as total_sold,
	avg(discount_pct) as discount_price
	from order_items
	group by product_id
	having sum (quantity) >5
	and avg(discount_pct) >5;
	
-- Q18. Customer activity analysis
-- The management team wants to identify customers who have:
-- - Placed at least 3 orders.
-- - Their latest order date must be after 1 January 2025.
-- Use the orders table.
	select customer_id,
	count(order_id) as total_orders,
	max(order_date) as latest_order_date
	from orders
	group by customer_id
	having count(order_id)>=3
	and max(order_date)>'2025-01-01';
	
	-- Q19. Product category performance
	-- The management team wants categories where:
	-- - Total product price is greater than 30,000.
	-- - Average product price is greater than 5,000.
	-- - The category contains at least 3 products.
	-- Use the products table.
	 	select category,
       sum(price) AS total_price,
       avg(price) AS avg_price,
       count(product_id) AS total_products
from products
group by  category
having sum(price) > 30000
   and avg(price) > 5000
   and count(product_id) >= 3;

	-- Q20. Department workforce analysis
	
	-- The HR manager wants a department-wise and job-title-wise report. Identify combinations where:
	-- - Total employees are at least 2.
	-- - Average salary is greater than 45,000.
	-- - Maximum salary is greater than 70,000.
	select dept_id,
       job_title,
       count(emp_id) as total_employees,
       avg(salary) as avg_salary,
       max(salary) as max_salary
	from employees
	group by dept_id, job_title
	having count(emp_id) >= 2
   and avg(salary) > 45000
   and max(salary) > 70000;
