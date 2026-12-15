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
-- WITH high_earners AS (select name,salary from employees where salary>50000)
-- SELECT name,salary from high_earners ORDER by salary DESC;

-- WITH department_counts AS (
-- select department_id,count(*) AS employee_count from employees where department_id IS NOT NULL group by department_id
-- )

-- select department_id,employee_count from department_counts where employee_count>1 order by department_id;

-- WITH company_average AS (
--  select AVG(salary) AS average_salary from employees
-- )

-- select name,salary from employees where salary>(select average_salary from company_average) order by salary DESC;

