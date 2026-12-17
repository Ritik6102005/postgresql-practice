
select*from customers;
select*from departments;
select*from employees;
select*from order_items;
select*from orders;
select*from products;
----DAY-4----

-- Module 1 – Advanced ORDER BY
-- Q1. Display all employees sorted by salary from highest to lowest.
	select concat(first_name,' ',last_name) as full_name,job_title,salary
	from employees
	order by salary desc;

-- Q2. Display employees sorted by department ID in ascending order and salary in descending order within each department.
	select dept_id,concat(first_name,' ',last_name) as full_name,job_title,salary
	from employees
	order by dept_id , salary desc;
	
-- Q3. Display customers sorted by city alphabetically and signup date from newest to oldest.
	select customer_name,city,signup_date
	from customers
	order by city asc,signup_date desc;
	
-- Q4. Display all products sorted by category alphabetically and then price from highest to lowest.
	select product_name,category,price
	from products
	order by category asc,price desc;
	
-- Module 2 – LIMIT and OFFSET
-- Q5. Find the top 5 highest-paid employees.
	select concat(first_name,' ',last_name) as full_name,job_title,salary
	from employees
	order by salary desc
	limit 5;
	
-- Q6. Find the 3 cheapest products.
	select product_name,category,price
	from products
	order by price asc
	limit 3;

-- Q7. Display the 5 most recent orders.
	select order_id, customer_id, order_date, status
	from orders
	order by order_date desc
	limit 5;

-- Q8. Display employees ranked from position 6 to position 10 based on salary (highest first).
	select concat(first_name,' ',last_name) as full_name,salary
	from employees
	order by salary desc
	limit 5
	offset 5;
	
-- Module 3 – Business ranking and sorting
-- Q9. Find the 3 highest-paid employees in department 2.
	select dept_id,concat(first_name,' ',last_name) as full_name,job_title,salary
	from employees
	where dept_id=2
	order by salary desc
	limit 3;
	
-- Q10. Display the 5 most recently registered customers.
	select customer_name,signup_date
	from customers
	order by signup_date desc
	limit 5;

-- Q11. Display the 5 most expensive products, excluding products from the Stationery category.
	select product_name,category,price
	from products
	where category<>'Stationery'
	order by price desc
	limit 5;

-- Q12. Display all orders in chronological order, oldest first. If two orders have the same date, sort by order ID descending.
	select order_date,order_id
	from orders
	order by order_date asc,order_id desc;
	
-- Module 4 – Calculated sorting
-- Q13. Display employee names, salary and annual salary. Sort by annual salary from highest to lowest.
	select dept_id,concat(first_name,' ',last_name) as full_name,job_title,salary*12 as anual_salary
	from employees
	order by anual_salary desc;

-- Q14. Display product name, price and a calculated price after a 10% discount. Sort by discounted price from lowest to highest.
	select product_name,price,price*0.90 as discount_price
	from products
	order by discount_price asc;

-- Q15. Display order item ID, product ID, quantity and discount percentage. Sort by quantity from highest to lowest and discount percentage from highest to lowest.
	select item_id,order_id,product_id,quantity,discount_pct
	from order_items
	order by quantity desc,discount_pct desc;
	
-- Q16. Display all employees, sorting employees with missing manager IDs first, followed by employees with manager IDs.
	select manager_id,concat(first_name,' ',last_name) as full_name,job_title,salary
	from employees
	order by manager_id is null desc, manager_id asc;

-- Module 5 – Real-world Data Analyst challenges
-- Q17. Sales reporting: Display the 10 most recent orders. Show order ID, customer ID, order date and status.
	select  order_id, 
    customer_id, 
    order_date, 
    status
	from orders
	order by order_date desc
	limit 10;

-- Q18. HR reporting: Display employees sorted by department, then hire date from oldest to newest, and salary from highest to lowest.
	select dept_id,concat(first_name,' ',last_name) as full_name,job_title,salary,hire_date
	from employees
	order by dept_id asc,hire_date asc, salary desc;
	
-- Q19. Inventory reporting: Display the 5 products with the highest price. If prices are equal, sort by product name alphabetically.
	select product_name,category,price
	from products
	order by price desc ,product_name asc
	limit 5;
	
-- Q20. Management reporting: Display employees with their full name, department ID and salary. Sort by:
-- - Department ID ascending.
-- - Salary descending.
-- - Employee name alphabetically when salaries are equal.
	SELECT dept_id,concat(first_name,' ',last_name) as full_name,job_title,salary,hire_date
	from employees
	order by dept_id asc, salary desc, full_name asc;
	