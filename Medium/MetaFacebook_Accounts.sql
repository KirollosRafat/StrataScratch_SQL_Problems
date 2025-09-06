WITH status_selection AS
(
SELECT status  
FROM fb_account_status
WHERE status_date = '2020-01-10'
),
total_count AS
(
SELECT COUNT(status) AS total_status_count
FROM fb_account_status
WHERE status_date = '2020-01-10'
)
SELECT (COUNT(status)/total_status_count) AS closed_status_ratio
FROM status_selection
INNER JOIN total_count
WHERE status = 'closed';