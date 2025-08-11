-- Employees table
CREATE TABLE Employees (
    emp_id INT PRIMARY KEY,      
    emp_name VARCHAR(50),         
    department VARCHAR(50)        
);
-- Projects table 
-- ===========================================
CREATE TABLE Projects (
    project_id INT PRIMARY KEY,   -- Project ka unique ID
    project_name VARCHAR(100),    -- Project ka naam
    client_name VARCHAR(50)       -- Client ka naam
);
-- Assignments table
CREATE TABLE Assignments (
    emp_id INT,
    project_id INT,
    role VARCHAR(50),             -- Employee ka role is project me
    PRIMARY KEY (emp_id, project_id),
    FOREIGN KEY (emp_id) REFERENCES Employees(emp_id),
    FOREIGN KEY (project_id) REFERENCES Projects(project_id)
);
-- Employees me sample data
INSERT INTO Employees VALUES
(1, 'Amit Sharma', 'IT'),
(2, 'Priya Verma', 'Marketing'),
(3, 'Ravi Kumar', 'Finance'),
(4, 'Neha Singh', 'IT'),
(5, 'Karan Mehta', 'HR'); -- Iska koi project assign nahi hai

-- Projects me sample data
INSERT INTO Projects VALUES
(101, 'Website Redesign', 'Infosys'),
(102, 'SEO Optimization', 'TCS'),
(103, 'Financial Audit', 'Wipro'),
(104, 'Cloud Migration', 'Tech Mahindra'); -- Isme koi employee nahi hai

-- Assignments me sample data
INSERT INTO Assignments VALUES
(1, 101, 'Developer'),
(2, 102, 'SEO Specialist'),
(3, 103, 'Auditor'),
(4, 101, 'Tester'),
(1, 102, 'Developer');

-- Employees, a = Assignments, p = Projects
 -- INNER JOIN: Sirf wahi rows dikhayega jaha dono tables me matching data ho
-- Yaha sirf wahi employees aayenge jo kisi project me assigned hai
SELECT e.emp_name, p.project_name, a.role
FROM Employees e
INNER JOIN Assignments a ON e.emp_id = a.emp_id
INNER JOIN Projects p ON a.project_id = p.project_id;
-- LEFT JOIN: Left table (Employees) ke saare rows dikhayega,

-- chahe right table me match ho ya na ho
-- Yaha sabhi employees aayenge, chahe unka project ho ya na ho

SELECT e.emp_name, p.project_name, a.role
FROM Employees e
LEFT JOIN Assignments a ON e.emp_id = a.emp_id
LEFT JOIN Projects p ON a.project_id = p.project_id;

-- RIGHT JOIN: Right table (Projects) ke saare rows dikhayega,
-- chahe left table me match ho ya na ho
-- Yaha sabhi projects aayenge, chahe usme employee ho ya na ho
SELECT e.emp_name, p.project_name, a.role
FROM Employees e
RIGHT JOIN Assignments a ON e.emp_id = a.emp_id
RIGHT JOIN Projects p ON a.project_id = p.project_id;

-- FULL OUTER JOIN: MySQL me direct FULL JOIN nahi hota,
-- isliye hum LEFT JOIN aur RIGHT JOIN ka UNION le rahe hain
-- Isme dono taraf ke saare records aayenge
SELECT e.emp_name, p.project_name, a.role
FROM Employees e
LEFT JOIN Assignments a ON e.emp_id = a.emp_id
LEFT JOIN Projects p ON a.project_id = p.project_id
UNION
SELECT e.emp_name, p.project_name, a.role
FROM Employees e
RIGHT JOIN Assignments a ON e.emp_id = a.emp_id
RIGHT JOIN Projects p ON a.project_id = p.project_id;





