# Write your MySQL query statement below
SELECT E.employee_id AS employee_id ,E.department_id  AS department_id 
FROM Employee AS E
WHERE E.primary_flag='Y' OR 'Y' NOT IN (SELECT DISTINCT EM.primary_flag
FROM  Employee AS EM
WHERE E.employee_id=EM.employee_id 
) 