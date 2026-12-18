select*from customers;
select*from departments;
select*from employees;
select*from order_items;
select*from orders;
select*from products;


---- DAY-5----

-- Module 1 – BETWEEN and NOT BETWEEN
-- Q1. Find employees whose salary is between 60,000 and 120,000, inclusive. Display name, department and salary.
	SELECT dept_id,concat(first_name,' ',last_name) as full_name,job_title,salary,hire_date
	from employees
	where salary between 60000 and 120000;
	
-- Q2. Find products whose prices are NOT between 2,000 and 10,000.
	select product_name,category,price
	from products
	where price not between 2000 and 10000;
	
-- Q3. Find customers who signed up between 1 January 2023 and 31 December 2024. Display customer name, city and signup date.
	select customer_name,city,signup_date
	from customers
	where signup_date between '2023-01-01' and '2024-12-31';
	
-- Q4. Find order items where quantity is between 3 and 10 and discount percentage is greater than 5%.
	select order_id,quantity,discount_pct
	from order_items
	where quantity between 3 and 10 
	AND discount_pct>5;
	
-- Module 2 – IN and NOT IN
-- Q5. Find employees belonging to departments 1, 2 and 4, with salary above 70,000.
	select dept_id,concat(first_name,' ',last_name) as full_name,job_title,salary,hire_date
	from employees
	where dept_id in ('1','2','4') and salary >70000;
	
-- Q6. Find customers who are NOT from Ahmedabad, Mumbai, Surat or Delhi.
	select customer_name,city
	from customers
	where city not in ('Ahmedabad','Mumbai','Surat','Delhi');
	
-- Q7. Find orders whose status is either Delivered, Shipped or Processing, and whose order date is after 1 January 2024.
	select order_id,status,order_date
	from orders
	where status in('Delivered','Shipped','Processing') and order_date >'2024-01-01';
	
-- Q8. Find products belonging to Electronics, Furniture or Stationery, excluding products priced below 1,000.
	select product_name,category,price
	from products
	where category in('Electronics','Furniture','Stationery')
	and price >=1000;
	
	-- Module 3 – LIKE and ILIKE (Pattern Matching)
-- Understand wildcards:
-- Symbol	Meaning	Example
-- %	Any number of characters	'A%'
-- _	Exactly one character	'A_'
-- LIKE	Case-sensitive pattern matching	'A%'
-- ILIKE	Case-insensitive pattern matching	'a%'
-- Q9. Find customers whose names start with the letter A.
	select customer_name,city
	from customers 
	where customer_name like 'A%';
	
-- Q10. Find employees whose first name ends with the letter 'a'.
	select  first_name,job_title
	from employees
	where first_name like '%a';
	
-- Q11. Find customers whose email contains gmail.
	select customer_name,email
	from customers
	where email like '%gmail%';

-- Q12. Find products whose names contain the word Mouse, ignoring uppercase and lowercase differences.
	select product_name,category
	from products 
	where product_name ilike '%mouse%';
	
-- Q13. Find employees whose first name contains exactly five characters.
	select first_name,job_title
	from employees
	where first_name like '_____';

-- Q14. Find customers whose names have the letter 'a' as the second character.
	select customer_name
	from customers
	where customer_name like '_a%';
	
-- Module 4 – Advanced Filtering Combinations
-- Q15. Find employees whose salary is between 50,000 and 100,000, belonging to department 1 or 2, and whose first name starts with 'A'.
	select dept_id,first_name,last_name,job_title,salary
	from employees
	where salary between 50000 and 100000 
	and dept_id in (1,2) 
	and first_name like 'A%';
	
-- Q16. Find customers who are from Ahmedabad or Surat, have a Gmail email address, and signed up after 1 January 2023.
	select customer_name,city,email,signup_date
	from customers
	where city in('Ahmedabad','Surat')
	and email like '%gmail%'
	and signup_date >'2023-01-01';
	
-- Q17. Find products whose category is Electronics or Furniture, whose product name contains the letter 'o', and whose price is between 1,000 and 20,000.
	select product_name,category,price
	from products
	where category in('Electronics','Furniture')
	and product_name like '%o%'
	and price between 1000 and 20000;
	
-- Module 5 – Real-world Data Analyst Challenges
-- Q18. HR analysis: Find employees hired between 2020 and 2023, excluding employees in department 3, whose salary is above 60,000. Sort by salary from highest to lowest.
	select dept_id,concat(first_name,' ',last_name) as full_name,job_title,salary,hire_date
	from employees
	where hire_date between '2020-01-01' and '2023-12-31'
	and dept_id <> 3
	and salary >60000
	order by salary desc;
	
-- Q19. Sales analysis: Find orders with status Delivered or Shipped, placed during 2024, and belonging to customers with IDs between 2 and 6. Sort by newest order first.
	select order_id,status,order_date,customer_id
	from orders
	where status in ('Delivered','Shipped')
	and order_date between '2024-01-01' and '2024-12-31'
	and customer_id between 2 and 6
	order by order_date desc;
	
-- Q20. Customer analysis: Find customers whose names start with A, R or S, whose email contains Gmail, and who are NOT from Mumbai or Delhi. Sort by signup date from newest to oldest.
	select customer_name,city,email,signup_date
	from customers
	where (customer_name like 'R%'
			or customer_name like 'A%'
        	or customer_name like 'S%')

	and email like '%gmail%'
	and city not in('Mumbai','Delhi')
	order by signup_date desc;