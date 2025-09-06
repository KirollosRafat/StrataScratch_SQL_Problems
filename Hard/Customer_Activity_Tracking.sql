# Given the users' sessions logs on a particular day, calculate how many hours each user was active that day.


# Note: The session starts when state=1 and ends when state=0.

WITH hours_table AS
(SELECT cust_id,state,timestamp,
CASE
WHEN state = 0 THEN LAG(timestamp) OVER(PARTITION BY cust_id ORDER BY timestamp)
END  AS prev_stamp
FROM cust_tracking
) 
SELECT cust_id,SUM(TIME_TO_SEC(TIMEDIFF(timestamp, prev_stamp)) / 3600) AS total_hours
FROM hours_table
GROUP BY cust_id;