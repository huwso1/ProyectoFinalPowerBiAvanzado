
SELECT 
    e.first_name, 
    e.last_name, 
    e.salary, 
    j.job_title, 
    d.department_name
FROM employees e
INNER JOIN jobs j ON e.job_id = j.job_id
INNER JOIN departments d ON e.department_id = d.department_id
WHERE e.salary > 8000;



SELECT e.first_name, e.last_name, e.email, l.street_address
FROM employees e
INNER JOIN departments d ON e.department_id = d.department_id
INNER JOIN locations l ON d.location_id = l.location_id
WHERE l.city IN ('London', 'Southlake');


SELECT d.department_name, c.country_name, SUM(e.salary) AS total_payroll
FROM employees e
INNER JOIN departments d ON e.department_id = d.department_id
INNER JOIN locations l ON d.location_id = l.location_id
INNER JOIN countries c ON l.country_id = c.country_id
GROUP BY d.department_name, c.country_name
HAVING SUM(e.salary) > 20000

