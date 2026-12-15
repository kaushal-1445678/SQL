-- create table departments(
-- department_id INTEGER PRIMARY KEY,
-- department_name TEXT NOT NULL
-- );

-- create table employees(
-- emp_id INTEGER PRIMARY KEY,
-- name TEXT NOT NULL,
-- salary INTEGER,
-- department_id INTEGER,
-- manager_id INTEGER
-- );

-- insert into departments VALUES
-- (101,'IT'),
-- (102,'HR'),
-- (103,'Sales'),
-- (104,'Finance'),
-- (105,'Marketing');

-- insert into employees VALUES
-- (1,'Rahul',50000,101,NULL),
-- (2,'Amit',45000,102,1),
-- (3,'Neha',70000,101,1),
-- (4,'Priya',40000,103,2),
-- (5,'Vikas',90000,104,2),
-- (6,'Rohit',55000,102,3),
-- (7,'Karan',60000,NULL,NULL);

-- select * from employees;

-- select e.name,e.department_id,e.salary from employees As e Where e.salary>(select AVG(department_employees.salary) from employees As department_employees where department_employees.department_id=e.department_id);

-- select e.name,e.department_id,e.salary from employees AS e where e.salary =(select MAX(department_employee.salary) from employees As department_employee where department_employee.department_id=e.department_id) order by e.salary;

-- select d.department_name from departments AS d where exists(select 1 from employees As e where e.department_id=d.department_id)

-- select d.department_name from departments As d where not exists (select 1 from employees As e  where e.department_id=d.department_id);

