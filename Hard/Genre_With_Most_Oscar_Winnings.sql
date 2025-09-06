
#Find the genre of the person with the most number of oscar winnings.

# If there are more than one person with the same number of oscar wins, return the first one in alphabetic order based on their name. Use the names as keys when joining the tables#
WITH oscars AS
(SELECT top_genre,COUNT(winner) AS oscars_number 
FROM oscar_nominees AS osc
JOIN nominee_information AS nom
 ON osc.nominee = nom.name
WHERE winner = 1
GROUP BY nominee
) 
SELECT top_genre
FROM oscars
WHERE oscars_number = (SELECT MAX(oscars_number) FROM oscars);