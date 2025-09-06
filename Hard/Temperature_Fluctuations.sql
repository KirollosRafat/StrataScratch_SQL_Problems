SELECT `date`
FROM
(SELECT *,LAG(temperature) OVER(ORDER BY `date`) AS prev_temp
FROM temperatures) AS Fluctuations_table
WHERE temperature > prev_temp AND prev_temp IS NOT NULL;