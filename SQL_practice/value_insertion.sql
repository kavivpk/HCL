use hcl;

-- Question 11 – College Course Registration
-- A college has a courses table to store course details. The table contains the course ID, course name, duration in months, and course fee.
-- The college wants to add the details of three new courses to the table.
-- TABLE STRUCTURE
-- Table: courses
-- Constraint	Column	Data Type
-- —	course_id	int
-- —	course_name	varchar(100)
-- —	duration_months	int
-- —	course_fee	decimal(10,2)
-- Write SQL statements to insert the following three courses into the courses table.
-- course_id	course_name	duration_months	course_fee
-- 101	Python Programming	6	25000.00
-- 102	Data Science	8	35000.00
-- 103	Machine Learning	10	45000.00

 
insert into course values(101,'python programming' ,6,25000.00),(103,'Data Science' ,8,35000.00),(103,'Machinie Learning' ,10,45000.00);
select * from course;

-- Question 12 – Hospital Patient Registration
-- A hospital has a patients table to maintain patient information. The table stores the patient ID, patient name, age, gender, and city.
-- The hospital wants to register three new patients in the system.
-- Table: patients
-- Constraint	Column	Data Type
-- —	patient_id	int
-- —	patient_name	varchar(100)
-- —	age	int
-- —	gender	varchar(20)
-- —	city	varchar(50)
-- Write SQL statements to insert the following patient records into the patients table.
-- patient_id	patient_name	age	gender	city
-- 201	Arun Kumar	35	Male	Chennai
-- 202	Priya Sharma	29	Female	Coimbatore
-- 203	Karthik Raj	42	Male	Madurai

insert into patient values(201,'arun kumar',35,'male','Chennai'),(202,'priya sharma',29,'female','coimbatore'),(203,'karthik raj',42,'male','madurai');
select * from patient;

-- Question 13 – Employee Salary Records
-- A company has an employees table to maintain employee information. The employee_id is the primary key, and the table stores the employee name, department, and salary.
-- The company wants to add three new employees to the database.
-- Table: employees
-- Constraint	Column	Data Type
-- PK	employee_id	int
-- —	employee_name	varchar(100)
-- —	department	varchar(50)
-- —	salary	decimal(10,2)
-- Write SQL statements to insert the following employee records into the employees table.
-- employee_id	employee_name	department	salary
-- 301	Meena Krishnan	HR	42000.00
-- 302	Rahul Kumar	IT	58000.00
-- 303	Divya Raj	Finance	51000.00

describe employee ;
insert into employee values (301,'meena krishnan' ,'hr',42000.00),(302,'rahul kumar','IT',58000.00),(303,'divuya raj' ,'finance',51000.00);
select * from employee;

-- Question 14 – Bank Account Registration
-- A bank has a bank_accounts table to maintain customer account details. The table contains the account ID, customer name, account number, balance, and account status.
-- The account_id is the primary key, and the account_number must be unique.
-- The bank wants to register three new accounts. The status should be automatically assigned as Active using the default value defined in the table.
-- Table: bank_accounts
-- Constraint	Column	Data Type
-- PK	account_id	int
-- NN	customer_name	varchar(100)
-- NN UQ	account_number	varchar(20)
-- —	balance	decimal(12,2)
-- DF	status	varchar(20)
-- DF: status = 'Active'
-- Write SQL statements to insert the following three account records into the bank_accounts table.
-- The status column should not be explicitly specified so that its default value is applied.
-- account_id	customer_name	account_number	balance
-- 401	Suresh Kumar	ACC10001	25000.00
-- 402	Anitha Devi	ACC10002	45000.00
-- 403	Mohan Raj	ACC10003	18000.00
-- Assume the bank_accounts table is already created.

describe bank_account;
insert into bank_account (acc_id, custom_name, acc_no, balance)values(401,'suresh','acc10001',52000.00),(402,'anitha','acc10002',45000.00),(403,'mohan','acc10003',18000.00);
select * from bank_account;


-- Question 15 – Student Course Enrollment
-- A college has students, courses, and enrollments tables to maintain student course enrollment information.
-- The college wants to register three students, add two courses, and enroll the students in those courses.
-- TABLE STRUCTURE
-- Table: students
-- Constraint	Column	Data Type
-- PK	student_id	int
-- NN	student_name	varchar(100)
-- NN UQ	email	varchar(150)
-- CHK	age	int
-- CHK: age >= 17
-- Table: courses
-- Constraint	Column	Data Type
-- PK	course_id	int
-- NN UQ	course_name	varchar(100)
-- CHK	duration_months	int
-- CHK: duration_months > 0
-- Table: enrollments
-- Constraint	Column	Data Type
-- PK	enrollment_id	int
-- FK NN	student_id	int
-- FK NN	course_id	int
-- DF	enrollment_status	varchar(20)
-- UQ: (student_id, course_id)
-- DF: enrollment_status = 'Active'
-- Write SQL statements to:
-- •	Insert the following three students into the students table.
-- •	Insert the following two courses into the courses table.
-- •	Insert the specified enrollment records into the enrollments table.
-- student_id	student_name	email	age
-- 501	Arun Prakash	arun@example.com	20
-- 502	Kavya Devi	kavya@example.com	19
-- 503	Rohit Kumar	rohit@example.com	21

-- Course Records
-- course_id	course_name	duration_months
-- 601	Python Programming	6
-- 602	Data Science	8

-- Enrollment Records
-- enrollment_id	student_id	course_id
-- 701	501	601
-- 702	502	601
-- 703	503	602
describe stud;
insert into stud values(501,'arun','arun@example.com',20),(502,'kavya','kavya@example.com',19),(503,'rohit','rohit@example.com',21);
select * from stud;

describe courses;
insert into courses values(601,'python programming',6),(602,'java programming',8),(603,'data science',7);
select * from courses;

describe enrollment;
insert into enrollment (enroll_id,stud_id,course_id)values(701,501,601),(702,502,601),(703,503,602);
select * from enrollment;
show tables;