SELECT ABS((SELECT MAX(salary) FROM db_employee AS emp
INNER JOIN db_dept AS dept 
ON emp.department_id = dept.id
WHERE department = 'engineering') - (SELECT MAX(salary) FROM db_employee AS emp
INNER JOIN db_dept AS dept 
ON emp.department_id = dept.id
WHERE department = 'marketing')) AS total_difference;