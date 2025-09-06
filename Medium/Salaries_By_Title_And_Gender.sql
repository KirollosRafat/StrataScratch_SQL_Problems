WITH CTE AS
(
SELECT sf.id,employee_title AS title ,sex,salary,SUM(bonus) AS total_bonus
FROM sf_employee AS sf
JOIN sf_bonus AS bouns
ON sf.id = bouns.worker_ref_id
GROUP BY id
)
SELECT title,sex,AVG(salary + total_bonus) AS avg_compensation
FROM CTE
GROUP BY title;