SELECT *,
DENSE_RANK() OVER(ORDER BY sum_n_messages DESC) ## use dense rank as it doesn't skip ordering
FROM
(SELECT id_guest,SUM(n_messages) AS sum_n_messages
FROM airbnb_contacts
GROUP BY id_guest
ORDER BY sum_n_messages DESC) AS total_messages_table; ## Subquery