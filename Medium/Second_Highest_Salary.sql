
SELECT MAX(salary)
FROM employee
WHERE salary < (SELECT MAX(salary) FROM employee);

## Let's expand the problem to find NTH highest salary 

SELECT DISTINCT 
NTH_VALUE(salary,2) OVER(ORDER BY salary DESC
ROWS BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING) AS seconnd_highest`
FROM employee;

SELECT DISTINCT 
NTH_VALUE(salary,3) OVER(ORDER BY salary DESC
ROWS BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING) AS third_highest
FROM employee;