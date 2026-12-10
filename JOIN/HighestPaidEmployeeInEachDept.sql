SELECT Name,
       Department,
       Salary
FROM (
    SELECT e.name AS Name,
           d.department_name AS Department,
           e.salary AS Salary,
           RANK() OVER (
               PARTITION BY d.department_id
               ORDER BY e.salary DESC
           ) AS rnk
    FROM Employee e
    JOIN Department d
    ON e.department = d.department_name
) x
WHERE rnk = 1;