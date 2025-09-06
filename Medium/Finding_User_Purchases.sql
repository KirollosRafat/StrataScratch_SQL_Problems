
#Identify returning active users by finding users who made a second purchase within 1 to 7 days after their first purchase. 
#Ignore same-day purchases. 
#Output a list of these user_ids.

SELECT user_id
FROM 
(SELECT user_id,created_at,
ROW_NUMBER() OVER(PARTITION BY user_id ORDER BY created_at) AS day_number
FROM amazon_transactions
ORDER BY user_id,created_at) users_purchases
WHERE day_number IN (1,2)
GROUP BY user_id
HAVING MAX(created_at) - MIN(created_at) >= 1 AND MAX(created_at) - MIN(created_at)  <= 7;
