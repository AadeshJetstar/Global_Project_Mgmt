-- Internship TASK - 6

CREATE DATABASE sales_Trends_Analysis;

USE sales_Trends_Analysis;

CREATE TABLE Employees (
    emp_id INT PRIMARY KEY,      
    emp_name VARCHAR(50),         
    department VARCHAR(50)        
);

CREATE TABLE Projects (
    project_id INT PRIMARY KEY,   
    project_name VARCHAR(100),    
    client_name VARCHAR(50)       
);

SELECT  * FROM Projects;

CREATE TABLE Assignments (
    emp_id INT,
    project_id INT,
    role VARCHAR(50),            
    PRIMARY KEY (emp_id, project_id),
    FOREIGN KEY (emp_id) REFERENCES Employees(emp_id),
    FOREIGN KEY (project_id) REFERENCES Projects(project_id)
);

SELECT  * FROM Assignments;

INSERT INTO Employees VALUES
(1, 'Aadesh Chaurasiya', 'Manager'),
(2, 'Sandesh Chaurasiya', 'Marketing'),
(3, 'Upadesh Kumar', 'Finance'),
(4, 'Shavya Singh', 'IT'),
(5, 'Karan Mehta', 'HR'); 

INSERT INTO Projects VALUES
(101, 'Website Redesign', 'Infosys'),
(102, 'SEO Optimization', 'TCS'),
(103, 'Financial Audit', 'Wipro'),
(104, 'Cloud Migration', 'Tech Mahindra'); 

INSERT INTO Assignments VALUES
(1, 101, 'Developer'),
(2, 102, 'SEO Specialist'),
(3, 103, 'Auditor'),
(4, 101, 'Tester'),
(1, 102, 'Developer');

SELECT e.emp_name, p.project_name, a.role
FROM Employees e
INNER JOIN Assignments a ON e.emp_id = a.emp_id
INNER JOIN Projects p ON a.project_id = p.project_id;

SELECT e.emp_name, p.project_name, a.role
FROM Employees e
LEFT JOIN Assignments a ON e.emp_id = a.emp_id
LEFT JOIN Projects p ON a.project_id = p.project_id;

SELECT e.emp_name, p.project_name, a.role
FROM Employees e
RIGHT JOIN Assignments a ON e.emp_id = a.emp_id
RIGHT JOIN Projects p ON a.project_id = p.project_id;

SELECT e.emp_name, p.project_name, a.role
FROM Employees e
LEFT JOIN Assignments a ON e.emp_id = a.emp_id
LEFT JOIN Projects p ON a.project_id = p.project_id
UNION
SELECT e.emp_name, p.project_name, a.role
FROM Employees e
RIGHT JOIN Assignments a ON e.emp_id = a.emp_id
RIGHT JOIN Projects p ON a.project_id = p.project_id;





