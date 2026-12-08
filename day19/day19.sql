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

-- select e.name,d.department_name from employees AS e INNER JOIN departments AS d on e.department_id=d.department_id;

-- select e.name,d.department_name from employees AS e LEFT JOIN departments AS d on e.department_id=d.department_id;

-- select e.name,d.department_name from employees AS e RIGHT JOIN departments AS d on e.department_id=d.department_id; 

-- select e.name,d.department_name from employees AS e LEFT JOIN departments AS d on e.department_id=d.department_id where d.department_id IS NULL;

-- select d.department_name from departments AS d LEFT JOIN employees As e on d.department_id=e.department_id where emp_id IS NULL;

-- select e.name,COALESCE(d.department_name,'No Department') from employees As e LEFT JOIN departments As d on e.department_id=d.department_id;

-- select e.name,d.department_name from employees AS e INNER JOIN departments As d on e.department_id=d.department_id where d.department_name='IT';

-- select e.name,e.salary,d.department_name from employees AS e LEFT JOIN departments AS d on e.department_id=d.department_id where e.salary>50000;

-- select d.department_name, count(e.name) AS total_employees from departments AS d left join employees AS e on d.department_id=e.department_id group by d.department_name;

-- select d.department_name, count(e.name) AS total_employees from departments AS d left join employees As e on d.department_id=e.department_id group by d.department_name having count(e.name)>1;

-- select d.department_name,AVG(e.salary) AS Average_Salary from departments AS d LEFT JOIN employees AS e on d.department_id=e.department_id GROUP BY d.department_name;

-- select e.name AS employee,m.name AS manager FROM employees AS e LEFT JOIN employees AS m on e.manager_id=m.emp_id;

-- select  m.name As manager,Count(e.name) AS direct_reports from employees As m left join employees As e on e.manager_id=m.emp_id group by m.name;

-- select d.department_name,e.name from employees As e RIGHT JOIN departments AS d on e.department_id=d.department_id;

-- select d.department_name,e.name from employees As e Full outer JOIN departments AS d on e.department_id=d.department_id;


