CREATE DATABASE joinoptask1

CREATE Table employee (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(100),
    department VARCHAR(50),
    salary DECIMAL(10, 2)
);
INSERT INTO employee (emp_id, emp_name, department, salary) VALUES
(1, 'Alice', 'HR', 60000.00),
(2, 'Bob', 'Engineering', 80000.00),
(3, 'Charlie', 'Marketing', 70000.00),
(4, 'David', 'Engineering', 85000.00),
(5, 'Eve', 'HR', 62000.00);;

 SELECT * FROM employee;
CREATE Table department (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(50),
    location VARCHAR(100)
);
INSERT INTO department (dept_id, dept_name, location) VALUES
(1, 'HR', 'New York'),
(2, 'Engineering', 'San Francisco'),
(3, 'Marketing', 'Chicago');;

SELECT * FROM department;

CREATE Table project (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(100),
    dept_id INT,
    FOREIGN KEY (dept_id) REFERENCES department(dept_id)
);
INSERT INTO project (project_id, project_name, dept_id) VALUES
(1, 'Project A', 2),
(2, 'Project B', 3),
(3, 'Project C', 2);;
 SELECT * FROM project;
--example 1
 SELECT * FROM employee e
LEFT JOIN department d 
ON e.department = d.dept_name
WHERE d.location = 'San Francisco';


--example 2
 SELECT * FROM employee e
RIGHT JOIN department d
ON e.department = d.dept_name
WHERE e.salary > 70000;

--example 3
 SELECT * FROM employee e
FULL OUTER JOIN department d
ON e.department = d.dept_name
WHERE e.salary IS NULL OR d.location = 'Chicago';

--example 4
 SELECT * FROM employee e
LEFT JOIN project p
ON e.department = (SELECT dept_name FROM department WHERE dept_id = p.dept_id)
WHERE p.project_name IS NOT NULL;

--example 5
 SELECT * FROM department d
FULL JOIN project p
ON d.dept_id = p.dept_id
WHERE d.location = 'New York' OR p.project_name = 'Project C';

--example 6
 SELECT * FROM employee e
right JOIN project p
ON e.department = (SELECT dept_name FROM department WHERE dept_id = p.dept_id)
WHERE e.salary < 65000 OR p.project_name IS NULL;

--example 7
 SELECT * FROM employee e   
LEFT JOIN department d
ON e.department = d.dept_name
WHERE d.location IS NULL;

--example 8
 SELECT * FROM department d
RIGHT JOIN project p
ON d.dept_id = p.dept_id
WHERE d.dept_name = 'Engineering';

--example 9
 SELECT * FROM employee e
FULL JOIN project p
ON e.department = (SELECT dept_name FROM department WHERE dept_id = p.dept_id)
WHERE e.emp_name IS NULL OR p.project_name = 'Project A';

--example 10
 SELECT * FROM employee e
LEFT JOIN department d
ON e.department = d.dept_name
WHERE d.location = 'Chicago' OR e.salary > 75000;
