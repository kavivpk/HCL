use hcl;

-- Question 26 – Correct Patient Contact Number
-- A hospital maintains patient registration details in the patients table. During registration, the contact number of patient 1003 was entered incorrectly. The hospital has received the correct contact number and wants to update the record.
-- Write an SQL statement to update the contact number of patient 1003 to 9876543212.

update patients set contact_number = '9876543212' where patient_id = 1003;


-- Question 27 – Update Employee Department
-- A company has reorganized its departments. Employees who were previously assigned to the Support department are now part of the Customer Success department.
-- Write an SQL statement to change the department from Support to Customer Success for all applicable employees.

update employeesss set department = 'Customer Success' where department = 'Support';    

select * from employeesss;

-- Question 28 – Increase Product Price
-- An electronics store has increased the price of all products belonging to the Accessories category by 8% because of an increase in supplier costs.
-- Write an SQL statement to increase the price by 8% for all products in the Accessories category.

update product set price=price*1.08 where category = 'accessories';

select * from Product;

-- Question 29 – Update Delivery Charges
-- An online shopping company maintains delivery information in the orders table. Due to a revised delivery policy, orders with a total amount between 1000.00 and 5000.00 will have a delivery charge of 75.00.
-- Orders outside this range should not be modified.
-- order_id	customer_name	total_amount	delivery_charge	order_status
-- 4001	Arun Kumar	850.00	50.00	Confirmed
-- 4002	Priya Devi	1500.00	50.00	Confirmed
-- 4003	Karthik Raj	3200.00	50.00	Shipped
-- 4004	Meena Sharma	6200.00	0.00	Confirmed
-- 4005	Suresh Kumar	5000.00	50.00	Processing
-- 4006	Divya Raj	750.00	50.00	Confirmed
-- Write an SQL statement to update the delivery_charge to 75.00 for orders whose total_amount is between 1000.00 and 5000.00, including both boundary values.

update ordersss set delivery_charge = 75.00 where total_amount between 1000.00 and 5000.00;

select * from ordersss

-- Question 30 – Upgrade Customer Membership
-- A retail company has introduced a Gold membership for customers who have spent at least 75000.00. Customers who meet this condition should be upgraded from Regular to Gold, and their discount percentage should be changed to 15.00.
-- Write an SQL statement to upgrade customers to Gold membership and set their discount to 15.00 when their total_spent is at least 75000.00.

update  custom set membership = 'Gold', discount = 15.00 where total_spent >= 75000.00;
select * from custom

-- Question 31 – Update Library Book Availability
-- A library maintains book records in the books table. Books belonging to the Programming and Database categories are being returned to the library and are now available for borrowing.
-- book_id	book_title	category	available_copies	shelf_no
-- 6001	Python Basics	Programming	0	S101
-- 6002	World History	History	3	S205
-- Write an SQL statement to update available_copies to 5 for all books belonging to either the Programming or Database category.

update books set available_copies = 5 where category in ('Programming', 'Database');

select * from books;


-- Question 32 – Update Employee Bonus
-- A company is reviewing employee performance. Employees who have completed between 3 and 6 years of experience will receive a bonus equal to 10% of their current salary.
-- employee_id	employee_name	department	experience_years	salary	bonus
-- 7001	Hari Prasad	Development	2	45000.00	0.00
-- 7002	Nisha Kumar	Testing	3	48000.00	0.00
-- Write an SQL statement to calculate and update the bonus as 10% of the salary for employees whose experience is between 3 and 6 years, including both boundary values.

update emp set bonus = salary * 0.10 where experience_years between 3 and 6;
select * from emp

-- Question 33 – Update Flight Status
-- An airline has postponed several flights because of bad weather. All flights scheduled from Chennai or Coimbatore with a current status of Scheduled must be changed to Delayed.
-- Write an SQL statement to change the status to Delayed for all flights whose source city is either Chennai or Coimbatore and whose current status is Scheduled.


update flights set status = 'Delayed' where source_city IN ('Chennai', 'Coimbatore') and status = 'Scheduled';
select  * from flights

-- Question 34 – Update Employee Designation and Salary
-- A software company is promoting employees who have worked in the company for at least 5 years and currently hold the designation Software Engineer.
-- Promoted employees should receive the designation Senior Software Engineer and a 12% salary increase.
-- Write an SQL statement to:
-- •	Change the designation to Senior Software Engineer.
-- •	Increase the salary by 12%.
-- Apply both changes only to employees whose current designation is Software Engineer and whose experience is at least 5 years.

update emplo set designation = 'Senior Software Engineer', salary = salary * 1.12 where designation = 'Software Engineer' and experience_years >= 5;
select * from emplo;

-- Question 35 – Update Product Stock and Status
-- An online store is reviewing products that have very low inventory. Products belonging to the Electronics or Accessories categories with stock below 10 must be restocked.
-- For every qualifying product, the stock must be increased by 20 units and the product status must be changed to In Stock.
-- Write an SQL statement to increase the stock_quantity by 20 and change the status to In Stock for products that:
-- •	belong to either the Electronics or Accessories category, and
-- •	have a stock_quantity less than 10.

update inventory set stock_quantity = stock_quantity + 20, status = 'In Stock'
where category in ('Electronics', 'Accessories') and stock_quantity < 10;

select * from inventory;


show tables ;