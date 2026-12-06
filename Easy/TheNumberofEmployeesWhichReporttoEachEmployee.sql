/* Write your T-SQL query statement below */

SELECT  
    e2.employee_id,  
    e2.name,  
    COUNT(e2.employee_id) AS reports_count,
    ROUND(AVG(e1.age * 1.0), 0) AS average_age
FROM employees AS e1
JOIN employees AS e2
    ON e1.reports_to = e2.employee_id
GROUP BY  
    e2.employee_id,  
    e2.name
ORDER BY  
    e2.employee_id;
