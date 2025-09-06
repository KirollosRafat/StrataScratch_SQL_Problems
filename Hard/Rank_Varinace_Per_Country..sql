#Compare the total number of comments made by users in each country between December 2019 and January 2020. For each month, rank countries by total comments using dense ranking (i.e., avoid gaps between ranks) in descending order. Then, return the names of the countries whose rank improved from December to January.

SELECT country
FROM 
(
WITH Country_Rank AS
(SELECT country,created_at,COUNT(number_of_comments) AS total_comments
FROM fb_comments_count AS c
JOIN fb_active_users AS u
 ON c.user_id = u.user_id
WHERE created_at BETWEEN '2019-12-01' AND '2020-01-31'
GROUP BY MONTH(created_at),country
ORDER BY country, created_at 
)
SELECT country,total_comments AS jun_number, 
LAG(total_comments) OVER(PARTITION BY country ORDER BY created_at) AS dec_number,
DENSE_RANK() OVER(PARTITION BY country ORDER BY created_at) AS ranking
FROM Country_Rank
) AS big_table
WHERE jun_number > dec_number;