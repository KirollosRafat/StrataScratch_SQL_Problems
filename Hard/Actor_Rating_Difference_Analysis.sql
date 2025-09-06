# You are given a dataset of actors and the films they have been involved in, including each film's release date and rating. 
# For each actor, calculate the difference between the rating of their most recent film and their average rating across all previous films (the average rating excludes the most recent one).

# Return a list of actors along with their average lifetime rating, the rating of their most recent film, and the difference between the two ratings. 
# Round the difference calculation to 2 decimal places. If an actor has only one film, return 0 for the difference and their only film’s rating for both the average and latest rating fields.


SELECT actor_name,recent_rating,avg_rating,
CASE
    WHEN rating_difference IS NULL THEN 0 
    ELSE rating_difference
END AS rating_difference
FROM 
(WITH rating AS
(
SELECT *,
RANK() OVER(PARTITION BY actor_name ORDER BY release_date DESC) AS ranking
FROM actor_rating_shift
)
SELECT a1.actor_name,recent_rating,
CASE 
    WHEN avg_rating IS NULL THEN recent_rating
    ELSE avg_rating
END AS avg_rating, 
CASE
WHEN recent_rating = avg_rating THEN 0 
ELSE ROUND((recent_rating - avg_rating),2) 
END AS rating_difference 
FROM
(SELECT actor_name, AVG(film_rating) AS recent_rating
FROM rating
WHERE ranking = 1
GROUP BY actor_name) AS a1
LEFT JOIN 
(SELECT actor_name,AVG(film_rating) AS avg_rating
FROM rating
WHERE ranking <> 1
GROUP BY actor_name) AS a2
    ON a1.actor_name = a2.actor_name) big_query;
