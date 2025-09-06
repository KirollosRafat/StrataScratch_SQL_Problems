#Calculate the net change in the number of products launched by companies in 2020 compared to 2019. Your output should include the company names and the net difference.
#(Net difference = Number of products launched in 2020 - The number launched in 2019.)

SELECT table_2020.company_name,(`new` - `old`) AS difference
FROM
(SELECT year,company_name,COUNT(product_name) AS `old`
FROM car_launches
WHERE year = 2019
GROUP BY company_name) AS table_2019
INNER JOIN (SELECT year,company_name,COUNT(product_name) AS `new`
FROM car_launches
WHERE year = 2020
GROUP BY company_name) AS table_2020 
ON table_2020.company_name = table_2019.company_name;