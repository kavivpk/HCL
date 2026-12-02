use hcl;

-- Part 3 – SELECT with WHERE, IN, BETWEEN and LIKE
-- Questions 16 to 25
-- Question 16 – Find Active Employees
-- Level: Easy
-- PROBLEM STATEMENT
-- A company wants to identify employees who are currently working in the organization.
-- TABLE RECORDS
-- Table: employees
-- employee_id	employee_name	department	status
-- 101	Arun	IT	Active
-- 102	Priya	HR	Inactive
-- 103	Karthik	Finance	Active
-- 104	Meena	IT	Active
-- 105	Rahul	Sales	Inactive
-- Write an SQL statement to display the employee_id, employee_name, and department of employees whose status is Active.

select emp_id,emp_name,dept_id , emp_status from employees where emp_status='active';

-- Question 17 – Find Employees from Selected Departments
-- A company wants to identify employees working in either the IT or Finance department.
-- Table: employees
-- employee_id	employee_name	department	salary
-- 201	Anitha	IT	55000
-- 202	Bala	HR	45000
-- 203	Deepak	Finance	60000
-- 204	Kavya	Sales	48000
-- 205	Naveen	IT	52000
-- Write an SQL statement to display the employee name, department, and salary of employees belonging to the IT or Finance department.

select e.emp_name, d.dept_name, e.salary FROM employees e inner join department d on e.dept_id = d.dept_id
where  d.dept_name IN ('IT', 'finance');

-- Question 18 – Find Products Within a Price Range
-- An online store wants to identify products priced between ₹1,000 and ₹5,000.
-- Table: products
-- product_id	product_name	category	price
-- 301	Keyboard	Accessories	1200.00
-- 302	Monitor	Electronics	8500.00
-- 303	Mouse	Accessories	900.00
-- 304	Headphones	Electronics	3500.00
-- 305	Webcam	Electronics	4500.00
-- Write an SQL statement to display the product_name and price of products priced between ₹1,000 and ₹5,000.

select product_name, price from product where price between 1000 and 5000;

-- Question 19 – Find Customers by Name Pattern
-- A retail company wants to find customers whose names start with the letter A.
-- Table: customers
-- customer_id	customer_name	city	membership
-- 401	Arun Kumar	Chennai	Gold
-- 402	Priya	Coimbatore	Silver
-- 403	Anitha	Madurai	Gold
-- 404	Ravi	Salem	Bronze
-- 405	Ajay	Chennai	Silver
-- Write an SQL statement to display the customer_id and customer_name of customers whose names start with A.

select customer_id, customer_name from customers where customer_name like 'a%';


-- Question 20 – Find Employees Within Salary Range and Department
-- A company wants to identify employees from the IT or Finance departments whose salary is between ₹50,000 and ₹80,000.
-- Table: employees
-- employee_id	employee_name	department	salary
-- 501	Suresh	IT	65000.00
-- 502	Divya	HR	70000.00
-- 503	Ganesh	Finance	78000.00
-- 504	Priya	Sales	55000.00
-- 505	Manoj	IT	48000.00
-- 506	Lakshmi	Finance	52000.00
-- Write an SQL statement to display the employee name, department, and salary of employees who belong to the IT or Finance department and have a salary between ₹50,000 and ₹80,000.

select e.emp_name, d.dept_name, e.salary FROM employees e inner join department d on e.dept_id = d.dept_id
where  d.dept_name IN ('IT', 'finance') and e.salary between 50000 and 80000;

-- Question 21 – Find Products by Category and Name Pattern
-- An electronics store wants to find products from either the Laptop or Mobile category whose product names contain the word Pro.
-- product_id	product_name	category	price
-- 601	Laptop Pro 14	Laptop	75000.00
-- 602	Mobile X1	Mobile	28000.00
-- 603	Mobile Pro Max	Mobile	65000.00
-- 604	Laptop Basic	Laptop	45000.00
-- 605	Tablet Pro	Tablet	32000.00
-- 606	Mobile Lite	Mobile	18000.00

-- Write an SQL statement to display the product name, category, and price of products belonging to the Laptop or Mobile category whose names contain Pro.
select product_name, category, price from product where category in ('Electronics', 'Accessories') and product_name like 'm%';


-- Question 22 – Find Orders Within Amount Range
-- An online shopping company wants to identify orders placed in 2025 where the order amount was between ₹2,000 and ₹10,000.
-- Table: orders
-- order_id	customer_name	order_year	total_amount
-- 701	Arun	2025	4500.00
-- 702	Priya	2024	6000.00
-- 703	Karthik	2025	12000.00
-- 704	Meena	2025	8500.00
-- 705	Rahul	2025	1500.00
-- 706	Divya	2025	3000.00
-- Write an SQL statement to display the order_id, customer_name, and total_amount of orders placed in 2025 with an amount between ₹2,000 and ₹10,000. 

select order_id, customer_name, total_amount
from orderss where order_year = 2025 and total_amount between 2000 and 10000;

-- Question 23 – Find Customers by City and Name Pattern
-- A delivery company wants to find customers from either Chennai or Coimbatore whose names end with the letter a.

-- customer_id	customer_name	city	total_orders
-- 801	Anitha	Chennai	12
-- 802	Priya	Coimbatore	8
-- 803	Karthik	Chennai	15
-- 804	Meena	Madurai	10
-- 805	Divya	Coimbatore	7
-- 806	Arun	Chennai	9
-- Write an SQL statement to display the customer ID, customer name, and city of customers who are from Chennai or Coimbatore and whose names end with a.

select customer_id, customer_name, city
from customers where city in ('Chennai', 'Coimbatore') and customer_name like '%a';

-- Question 24 – Find Employees Using Multiple Conditions
-- A company wants to identify experienced employees for a special project. The employees must belong to the IT, Data Science, or Engineering department, have between 3 and 8 years of experience, and have names containing the letter a.
-- Table: employees
-- employee_id	employee_name	department	experience_years	salary
-- 901	Karthik	IT	5	72000.00
-- 902	Priya	HR	6	68000.00
-- 903	Anjali	Data Science	4	85000.00
-- 904	Manoj	Engineering	9	90000.00
-- 905	Ravi	IT	2	55000.00
-- 906	Kavya	Engineering	7	78000.00
-- 907	Suresh	Finance	5	70000.00
-- Write an SQL statement to display the employee name, department, experience, and salary of employees who:
-- •	belong to IT, Data Science, or Engineering,
-- •	have between 3 and 8 years of experience, and
-- •	have the letter a in their name.

select employee_name, department, experience_years, salary from employeess
where department in ('IT', 'Data Science', 'Engineering') and experience_years between 3 and 8 and employee_name like '%a%';

-- Question 25 – Find Suitable Products for a Promotion
-- An online store is preparing a promotional campaign. Products are eligible if they belong to the Electronics, Accessories, or Computer category, have a price between ₹2,000 and ₹50,000, and their product name starts with either Smart or Pro.
-- Table: products
-- product_id	product_name	category	price
-- 1001	Smart Watch	Electronics	8500.00
-- 1002	Pro Keyboard	Accessories	4500.00
-- 1003	Smart Monitor	Electronics	28000.00
-- 1004	Basic Laptop	Computer	42000.00
-- 1005	Pro Mouse	Accessories	1800.00
-- 1006	Smart Laptop	Computer	48000.00
-- 1007	Pro Camera	Camera	35000.00
-- Write an SQL statement to display the product ID, product name, category, and price of products that:
-- •	belong to Electronics, Accessories, or Computer,
-- •	have a price between ₹2,000 and ₹50,000, and
-- •	have a product name starting with m or k.

select product_id, product_name, category, price from product
where category in ('Electronics', 'Accessories', 'Computer') and price between 2000 AND 50000 and (product_name like 'm%' or product_name like 'k%');



select * from product;
show tables;
