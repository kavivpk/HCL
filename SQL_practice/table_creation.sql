use hcl;

-- Question 1 – College Course Catalog
-- PROBLEM STATEMENT
-- A college wants to maintain a database for storing the details of courses offered to students. Each course has a course ID, course name, duration in months, and course fee.
-- Write a SQL statement to create the courses table with the specified columns and datatypes.
-- INPUT FORMAT
-- No console input.
-- OUTPUT FORMAT
-- The courses table must be created successfully.

    -- Query
create table course(
course_id int,
course_name varchar(100),
duration_month int,
course_fee decimal(10,2)
);


-- Question 2 – Hospital Patient Records
-- PROBLEM STATEMENT
-- A hospital wants to maintain basic patient information in its database. The system should store the patient ID, patient name, age, gender, and city.
-- Write a SQL statement to create the patients table with the specified columns and datatypes.
-- Query : 

create table patient(
patient_id int,
patient_name varchar(50),
age int,
gender varchar(20),
city varchar(20)
);


-- Question 3 – Employee Management
-- A company wants to maintain employee records. Every employee must have a unique employee ID that identifies the employee in the organization.
-- The system should store the employee ID, employee name, department, and salary.
-- Write a SQL statement to create the employees table with employee_id as the primary key.

-- Query :

create table employee (
employee_id int primary key,
employee_name varchar(100),
department varchar(50),
salary decimal(10,2)
);


-- Question 4 – Online Product Catalog
-- An e-commerce company wants to maintain its product catalog. Every product must have a unique product ID, and the product name is mandatory.
-- The system should store the product ID, product name, category, and price.
-- Write a SQL statement to create the products table with:
-- •	product_id as the primary key.
-- •	product_name as NOT NULL.

-- Query :

create table product(
product_id int primary key,
product_name varchar(100) not null,
category varchar(50),
price decimal(10,2)
);


-- Question 5 – Library Member Registration
-- A library wants to maintain the details of its registered members. Each member must have a unique member ID.
-- The member's name and email address are mandatory. No two members should be registered using the same email address.
-- Write a SQL statement to create the library_members table with:
-- •	member_id as the primary key.
-- •	member_name as NOT NULL.
-- •	email as NOT NULL and UNIQUE.
-- •	phone as an optional field.

-- Query 

create table libray_member(
memeber_id int primary key,
memeber_name varchar(100) not null,
email varchar(50) unique not null,
phone varchar(20)
);

-- Question 6 – Bank Account Management
-- A bank wants to maintain customer account details. The system should store the account ID, customer name, account number, balance, and status.
-- Every account must have a unique account ID and account number. The customer name and account number are mandatory. A newly created account should have the status Active by default.
-- Write a SQL statement to create the bank_accounts table with:
-- •	account_id as the primary key.
-- •	customer_name as NOT NULL.
-- •	account_number as NOT NULL and UNIQUE.
-- •	balance as an optional field.
-- •	status with a default value of Active.

-- Query : 

create table bank_account(
acc_id int primary key,
custom_name varchar(50) not null,
acc_no varchar(20) not null unique,
balance decimal(10,2),
Status varchar(20) default 'active'  
);


-- Question 7 – Employee Attendance System
-- A company wants to maintain employee attendance records. Each attendance record must have a unique attendance ID.
-- The attendance percentage must always be between 0 and 100. If no attendance status is specified, the system should consider the employee as Present.
-- Write a SQL statement to create the attendance table with:
-- •	attendance_id as the primary key.
-- •	employee_id as NOT NULL.
-- •	attendance_percentage between 0 and 100.
-- •	attendance_status with a default value of Present.

create table attendance(
attend_id int primary key ,
employee_id int not null, 
attend_percent decimal(5,2) check (attend_percent between 0 and 100),
attend_status varchar(20) default 'present'
);



-- Question 8 – Customer and Order Management
-- An online shopping application wants to maintain customer and order information.
-- Each customer has a unique customer ID, a name, and a unique email address. Every order belongs to an existing customer. The order amount cannot be negative, and a new order should have the status Pending by default.
-- Write SQL statements to create the customers and orders tables.
-- Apply the following constraints:
-- •	customer_id and order_id must be primary keys.
-- •	customer_name must be NOT NULL.
-- •	email must be NOT NULL and UNIQUE.
-- •	customer_id in orders must be NOT NULL and must reference customers.customer_id.
-- •	order_amount cannot be negative.
-- •	order_status must have the default value Pending.

-- Query : 

create table customer (
custom_id int primary key,
custom_name varchar(50) not null,
email varchar(30) not null unique 
);

create table orders(
order_id int primary key ,
custom_id int not null ,
order_amount decimal(10,2),
order_status varchar(20) default 'pending',
foreign key(custom_id) references customer(custom_id)
);



-- Question 9 – Department and Employee Management
-- A company wants to maintain department and employee information.
-- Each department has a unique department ID, a unique department name, and an optional location. Every employee must belong to an existing department.
-- Employee email addresses must be unique, salary cannot be negative, and the employment status should be Active by default.
-- Write SQL statements to create the departments and employees tables.
-- Apply the following constraints:
-- •	department_id and employee_id must be primary keys.
-- •	department_name must be NOT NULL and UNIQUE.
-- •	location is an optional field.
-- •	employee_name must be NOT NULL.
-- •	email must be NOT NULL and UNIQUE.
-- •	department_id in employees must be a foreign key.
-- •	salary cannot be negative.
-- •	employment_status must have the default value Active.

-- Query ;

create table department (
dept_id int primary key,
dept_name varchar(50) not null unique,
location varchar(40)
);

create table employees(
emp_id int primary key ,
emp_name varchar(40) not null ,
email varchar(30) not null unique,
dept_id int ,
salary decimal(10,2) check (salary >0),
emp_status varchar(15) default 'active',

foreign key(dept_id) references department(dept_id)
);

-- Question 10 – Student Course Enrollment System
-- A college wants to maintain student, course, and enrollment information.
-- Each student has a unique student ID and email address. Students must be at least 17 years old.
-- Each course has a unique course ID and course name. The course duration must be greater than zero.
-- A student can enroll in multiple courses, and a course can have multiple students, but a student cannot be enrolled in the same course more than once. The enrollment table must maintain the relationship between students and courses.
-- Write SQL statements to create the students, courses, and enrollments tables.
-- Apply the following constraints:
-- •	student_id must be the primary key.
-- •	student_name must be NOT NULL.
-- •	email must be NOT NULL and UNIQUE.
-- •	Student age must be at least 17.
-- •	course_id must be the primary key.
-- •	course_name must be NOT NULL and UNIQUE.
-- •	Course duration must be greater than zero.
-- •	enrollment_id must be the primary key.
-- •	student_id in enrollments must reference students.
-- •	course_id in enrollments must reference courses.
-- •	The combination of student_id and course_id in enrollments must be UNIQUE.
-- •	enrollment_status must have the default value Active.

-- Query : 

 create table stud(
 stud_id int primary key,
 stud_name varchar(50) not null ,
 email varchar(20) not null unique,
 age int check (age >=17)
 );
 
 create table courses(
 course_id int primary key,
 course_name varchar(30) not null unique,
 duration_month int check(duration_month>0)
 );
 
 create table enrollment(
 enroll_id int primary key,
 stud_id int not null,
 course_id int not null,
 enroll_status varchar(15) default 'active',
 
 foreign key (stud_id) references stud(stud_id),
  foreign key (course_id) references courses(course_id),
  constraint  ustud_course unique (stud_id,course_id)
 );

show tables

