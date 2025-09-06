WITH unique_users (full_name,video_id) AS
(SELECT DISTINCT CONCAT(user_firstname,' ',user_lastname),video_id
FROM user_flags
WHERE flag_id IS NOT NULL 
)
SELECT video_id,COUNT(video_id) AS num_unique_users
FROM unique_users
GROUP BY video_id
ORDER BY video_id;