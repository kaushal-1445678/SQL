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
-- with department_average AS (select department_id,AVG(salary) AS average_salary from employees WHERE department_id IS NOT NULL group by department_id),

-- high_department_average AS (select department_id,average_salary from department_average where average_salary>55000
-- )
-- select department_name,h.average_salary from high_department_average AS h INNER JOIN departments AS d ON h.department_id=d.department_id order by average_salary DESC;

WITH departments_count AS (select department_id,count(*) AS employee_count from employees where department_id IS NOT NULL group by department_id ),

large_department AS (select department_id,employee_count from departments_count where employee_count>=2 
)
select d.department_name,l.employee_count from departments AS d INNER JOIN large_department AS l ON d.department_id=l.department_id group by department_name; 
