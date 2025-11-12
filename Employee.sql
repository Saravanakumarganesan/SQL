CREATE DATABASE employee_db;
USE employee_db;


-- Employee master table
CREATE TABLE employee (
    emp_no INT PRIMARY KEY,
    birth_date DATE NOT NULL,
    first_name VARCHAR(14) NOT NULL,
    last_name VARCHAR(16) NOT NULL,
    gender ENUM('M', 'F') NOT NULL,
    hire_date DATE NOT NULL
);

-- Department list
CREATE TABLE department (
    dept_no CHAR(4) PRIMARY KEY,
    dept_name VARCHAR(40) NOT NULL
);

-- Employee-department relationship (history)
CREATE TABLE dept_emp (
    emp_no INT NOT NULL,
    dept_no CHAR(4) NOT NULL,
    from_date DATE NOT NULL,
    to_date DATE NOT NULL,
    PRIMARY KEY (emp_no, dept_no),
    FOREIGN KEY (emp_no) REFERENCES employee(emp_no),
    FOREIGN KEY (dept_no) REFERENCES department(dept_no)
);

-- Department managers (subset of employees)
CREATE TABLE dept_manager (
    emp_no INT NOT NULL,
    dept_no CHAR(4) NOT NULL,
    from_date DATE NOT NULL,
    to_date DATE NOT NULL,
    PRIMARY KEY (emp_no, dept_no),
    FOREIGN KEY (emp_no) REFERENCES employee(emp_no),
    FOREIGN KEY (dept_no) REFERENCES department(dept_no)
);

-- Salary history
CREATE TABLE salary (
    emp_no INT NOT NULL,
    amount INT NOT NULL,
    from_date DATE NOT NULL,
    to_date DATE NOT NULL,
    PRIMARY KEY (emp_no, from_date),
    FOREIGN KEY (emp_no) REFERENCES employee(emp_no)
);

-- Job titles
CREATE TABLE title (
    emp_no INT NOT NULL,
    title VARCHAR(50) NOT NULL,
    from_date DATE NOT NULL,
    to_date DATE NOT NULL,
    PRIMARY KEY (emp_no, title, from_date),
    FOREIGN KEY (emp_no) REFERENCES employee(emp_no)
);



-- Employees
INSERT INTO employee (emp_no, birth_date, first_name, last_name, gender, hire_date) VALUES
(1001, '1985-03-12', 'John', 'Doe', 'M', '2010-06-01'),
(1002, '1990-07-25', 'Jane', 'Smith', 'F', '2012-09-15'),
(1003, '1988-02-11', 'Alice', 'Brown', 'F', '2015-01-10'),
(1004, '1982-08-19', 'Bob', 'Johnson', 'M', '2009-03-20'),
(1005, '1993-12-30', 'Emily', 'Davis', 'F', '2018-07-22');

-- Departments
INSERT INTO department (dept_no, dept_name) VALUES
('d001', 'Human Resources'),
('d002', 'Finance'),
('d003', 'Engineering'),
('d004', 'Marketing');

-- Employee-Department assignments
INSERT INTO dept_emp (emp_no, dept_no, from_date, to_date) VALUES
(1001, 'd003', '2010-06-01', '9999-01-01'),
(1002, 'd001', '2012-09-15', '9999-01-01'),
(1003, 'd002', '2015-01-10', '9999-01-01'),
(1004, 'd004', '2009-03-20', '9999-01-01'),
(1005, 'd003', '2018-07-22', '9999-01-01');

-- Department managers
INSERT INTO dept_manager (emp_no, dept_no, from_date, to_date) VALUES
(1001, 'd003', '2020-01-01', '9999-01-01'),
(1004, 'd004', '2015-01-01', '9999-01-01');

-- Salaries
INSERT INTO salary (emp_no, amount, from_date, to_date) VALUES
(1001, 80000, '2022-01-01', '9999-01-01'),
(1002, 70000, '2023-01-01', '9999-01-01'),
(1003, 65000, '2023-06-01', '9999-01-01'),
(1004, 90000, '2022-03-01', '9999-01-01'),
(1005, 60000, '2023-02-15', '9999-01-01');

-- Titles
INSERT INTO title (emp_no, title, from_date, to_date) VALUES
(1001, 'Senior Engineer', '2020-01-01', '9999-01-01'),
(1002, 'HR Specialist', '2021-03-01', '9999-01-01'),
(1003, 'Financial Analyst', '2022-05-01', '9999-01-01'),
(1004, 'Marketing Director', '2015-01-01', '9999-01-01'),
(1005, 'Software Developer', '2018-07-22', '9999-01-01');



-- Employees currently in departments
CREATE VIEW current_dept_emp AS
SELECT emp_no, dept_no, from_date, to_date
FROM dept_emp
WHERE to_date = '9999-01-01';

-- Latest department employment record per employee
CREATE VIEW dept_emp_latest_date AS
SELECT emp_no, MAX(from_date) AS from_date, MAX(to_date) AS to_date
FROM dept_emp
GROUP BY emp_no;


select title.title, title.from_date, title.to_date, department.dept_name  
from title
join employee
on title.emp_no = employee.emp_no
join dept_emp
on employee.emp_no = dept_emp.emp_no
join department
on dept_emp.dept_no = department.dept_no;

select employee.emp_no, employee.first_name,employee.last_name,salary.amount
from employee
join salary
on employee.emp_no = salary.emp_no;


 
select employee.first_name,employee.last_name,department.dept_name
from dept_manager
inner join employee
on dept_manager.emp_no = employee.emp_no
join department
on dept_manager.dept_no = department.dept_no;

select employee.first_name,employee.last_name , employee.hire_date
from employee where year(hire_date) >2012 order by year(hire_date);

create view dept_salaries as
select department.dept_name , salary.amount 
from department 
join dept_emp 
on department.dept_no = dept_emp.dept_no
join salary
on dept_emp.emp_no = salary.emp_no;

select dept_name ,count(*) as count 
from dept_salaries
group by dept_name;

Use employee_db;
select employee.first_name , employee.last_name
from employee
inner join dept_manager
on employee.emp_no = dept_manager.emp_no;

select first_name from employee where gender = 'F';

create database college;
use college;

create table students (student_id int ,student_name varchar(25), age int ,department varchar(4), marks int);
alter table students add email varchar(30);
rename table students to college_students;

use employee_db;
-- Create table
CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(50),
    department VARCHAR(50),
    country VARCHAR(50),
    salary INT,
    performance_score INT
);

-- Insert data
INSERT INTO employees (employee_id, employee_name, department, country, salary, performance_score) VALUES
(1, 'John Smith', 'Sales', 'USA', 72000, 85),
(2, 'Maria Lopez', 'HR', 'Mexico', 54000, 78),
(3, 'Li Wei', 'IT', 'China', 83000, 92),
(4, 'Anna Müller', 'Finance', 'Germany', 65000, 88),
(5, 'James Brown', 'Sales', 'USA', 75000, 80),
(6, 'Emma Rossi', 'HR', 'Italy', 58000, 75),
(7, 'Ahmed Khan', 'IT', 'UAE', 90000, 95),
(8, 'Tom Lee', 'Sales', 'South Korea', 70000, 82),
(9, 'Sofia Garcia', 'Finance', 'Spain', 67000, 79),
(10, 'Jack Wilson', 'IT', 'Canada', 85000, 91),
(11, 'Sarah Kim', 'Sales', 'South Korea', 71000, 88),
(12, 'Raj Patel', 'IT', 'India', 80000, 87),
(13, 'Mia Johnson', 'HR', 'USA', 61000, 84),
(14, 'Maria Silva', 'HR', 'Brazil', 57000, 81),
(15, 'Hiro Tanaka', 'Sales', 'Japan', 72000, 90);


select country, count(*) as total from employees group by country having count(*) >3 ;

select department  from employees group by department having avg(performance_score) > 85;

select department ,max(salary) as salary from employees group by department order by salary desc;

select department ,min(salary) as salary from employees group by department order by salary desc;

