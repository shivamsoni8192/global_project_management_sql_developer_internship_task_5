# Global Project Management – SQL Developer Internship Task 5

This project is created as part of *SQL Developer Internship – Task 5, focusing on **Joins and Subqueries* in a real-world database scenario for global project management.

## 📌 Project Overview
The database is designed to manage projects, employees, clients, and tasks in a global project management system.  
It helps in tracking:
- Project details
- Assigned employees
- Client information
- Tasks and deadlines
- Status updates

## 🗂 Database Name
global_project_management_sql_developer_internship_task5

## 📊 Tables Used
1. *Projects* – Stores information about projects.
2. *Employees* – Stores employee details and roles.
3. *Clients* – Stores client/company details.
4. *Tasks* – Stores task descriptions, deadlines, and assigned employees.
5. *Assignments* – Links employees to projects.

## 🔍 Key SQL Concepts Used
- *INNER JOIN* – To fetch matching data from multiple tables.
- *LEFT JOIN / RIGHT JOIN* – To include unmatched data.
- *Subqueries* – For filtered data retrieval.
- *Aggregate Functions* – To calculate total tasks, completed tasks, etc.
- *Grouping* – To summarize project progress.

## 📌 Example Queries
```sql
-- Get all projects with their assigned client name
SELECT p.project_name, c.client_name
FROM Projects p
INNER JOIN Clients c ON p.client_id = c.client_id;

-- Get employees who are working on more than one project
SELECT e.employee_name, COUNT(a.project_id) AS total_projects
FROM Employees e
JOIN Assignments a ON e.employee_id = a.employee_id
GROUP BY e.employee_name
HAVING COUNT(a.project_id) > 1;

-- Find tasks due in the next 7 days

SELECT task_name, deadline
FROM Tasks
WHERE deadline BETWEEN CURDATE() AND DATE_ADD(CURDATE(), INTERVAL 7 DAY);


How to Use

1. Clone the repository.


2. Import the SQL script into your database (MySQL).


3. Run the example queries or create your own joins/subqueries.


4. Analyze the output for project insights.

📅 Internship Details

Internship Provider: Elevate Labs (under Ministry of MSME)

Task: Task 5 – Joins & Subqueries

Domain: Global Project Management

link - https://github.com/shivamsoni8192/global_project_management_sql_developer_internship_task_5
