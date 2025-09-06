WITH CTE AS (
    SELECT 
        facts.date,
        acc_dim.paying_customer,
        facts.downloads
    FROM ms_user_dimension AS user_dim 
    LEFT JOIN ms_acc_dimension AS acc_dim 
        ON user_dim.acc_id = acc_dim.acc_id
    JOIN ms_download_facts AS facts 
        ON facts.user_id = user_dim.user_id
)
SELECT 
    date,
    SUM(CASE WHEN paying_customer = 'no' THEN downloads ELSE 0 END) AS non_paying_downloads,
    SUM(CASE WHEN paying_customer = 'yes' THEN downloads ELSE 0 END) AS paying_downloads
FROM CTE
GROUP BY date
HAVING non_paying_downloads > paying_downloads
ORDER BY date;

#Find the total number of downloads for paying and non-paying users by date. 
#Include only records where non-paying customers have more downloads than paying customers. 
#The output should be sorted by earliest date first and contain 3 columns date, non-paying downloads, paying downloads. 
