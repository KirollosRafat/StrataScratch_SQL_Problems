SELECT games , MAX(athletes_number) AS athletes_count 
FROM 
(SELECT games,COUNT(DISTINCT id) AS athletes_number
FROM olympics_athletes_events
GROUP BY games
ORDER BY athletes_number DESC) AS games_and_athletes;
## execution time = 0.00645 


----------------------- ##-----------------------##----------------##-------------##
# maybe instead of using subqueries we will LIMIT clause
SELECT games,COUNT(DISTINCT id) AS athletes_number
FROM olympics_athletes_events
GROUP BY games
ORDER BY athletes_number DESC
LIMIT 1;
## execution time = 0.0064 not that much of improvement