-- This problem written in postgreSQL not MySQL
WITH CTE AS
(
SELECT 
    city,
    SUM(array_length(string_to_array(
        trim(both '{}' from amenities),  -- remove curly braces
        ','                              -- split by comma
    ), 1)) AS count_items
FROM airbnb_search_details
GROUP BY city
)
SELECT city
FROM CTE
WHERE count_items = (SELECT MAX(count_items) FROM CTE)