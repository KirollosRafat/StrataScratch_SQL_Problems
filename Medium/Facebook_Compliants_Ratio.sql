WITH processed_complaints AS
(SELECT type,COUNT(processed) AS processed_count
FROM facebook_complaints
WHERE processed = 1
GROUP BY type
),
total_compliants AS
(
SELECT type,COUNT(processed) AS total_compliants
FROM facebook_complaints
GROUP BY type
)
SELECT pro.type, ROUND(processed_count / total_compliants,2) AS ratio
FROM processed_complaints AS pro
JOIN total_compliants AS tot
ON pro.type = tot.type
GROUP BY pro.type;