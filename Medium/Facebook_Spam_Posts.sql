WITH total_table AS
(SELECT post_date,COUNT(viewer_id) AS total_count
from facebook_posts AS fb
JOIN facebook_post_views AS fb_views
ON fb.post_id = fb_views.post_id
## WHERE post_keywords = '[#spam#]' this is commented
GROUP BY post_date
),
spam_table AS
(
SELECT COUNT(viewer_id) AS spam_count
from facebook_posts AS fb
JOIN facebook_post_views AS fb_views
ON fb.post_id = fb_views.post_id
WHERE post_keywords = '[#spam#]'
GROUP BY post_date
)
SELECT DISTINCT post_date,(spam_count/total_count)*100 AS spam_percentage
FROM total_table
JOIN spam_table;