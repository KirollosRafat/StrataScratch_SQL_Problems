# Find the top 5 states with the most 5 star businesses. 
# Output the state name along with the number of 5-star businesses and order records by the number of 5-star businesses in descending order. 
#In case there are ties in the number of businesses, return all the unique states. 
# If two states have the same result, sort them in alphabetical order.

SELECT state,number
FROM
    (SELECT state, number,DENSE_RANK() OVER(ORDER BY number DESC) AS `rank`
    FROM
    (SELECT state,MAX(ranking) AS number
    FROM 
    (SELECT name,state,stars,review_count,
    ROW_NUMBER() OVER(PARTITION BY state ORDER BY review_count DESC) AS ranking
    FROM yelp_business
    WHERE stars = 5) AS ranked_states
GROUP BY state
ORDER BY number DESC) stack) AS final_stack
WHERE `rank` <= 5