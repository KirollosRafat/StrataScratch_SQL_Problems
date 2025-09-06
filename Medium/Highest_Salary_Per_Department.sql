WITH ranked_employees AS
(
SELECT department,first_name,salary,
DENSE_RANK() OVER(PARTITION BY department ORDER BY salary DESC) AS `rank`
FROM employee
)
SELECT department,first_name,salary
FROM ranked_employees
WHERE `rank` = 1;