# Find the best-selling item for each month. 
# The best-selling item is determined by the highest total sales amount, calculated as: total_paid = unitprice * quantity. 
#Output the month, description of the item, and the total amount paid.


SELECT invoicemonth,description,total_paid
FROM 
(
SELECT *,
RANK() OVER(PARTITION BY invoicemonth ORDER BY total_paid DESC) AS rnk
FROM 
(
WITH sellings AS
(SELECT SUBSTRING(invoicedate,6,2) AS invoicemonth,
description,
(unitprice * quantity) AS paid 
FROM online_retail
)
SELECT invoicemonth,description,
SUM(paid) AS total_paid
FROM sellings
GROUP BY invoicemonth,description
ORDER BY invoicemonth) total_sellings
) final_big_query
WHERE rnk = 1;