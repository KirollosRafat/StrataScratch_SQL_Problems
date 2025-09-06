SELECT CAST(SUBSTRING(inspection_date,1,4) AS UNSIGNED)   AS inspection_year,COUNT(violation_id)
FROM sf_restaurant_health_violations
WHERE business_name = 'Roxanne Cafe'
GROUP BY inspection_date
ORDER BY inspection_year ASC;