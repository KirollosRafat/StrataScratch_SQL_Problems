SELECT location,AVG(popularity) AS avg_pop
FROM facebook_employees AS emp
INNER JOIN facebook_hack_survey AS surv
ON emp.id = surv.employee_id
GROUP BY location
ORDER BY avg_pop DESC;