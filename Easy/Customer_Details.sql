SELECT first_name,last_name,city,order_details
FROM customers AS cus
LEFT JOIN orders AS orde # we need all the order_details even if NULLS
ON cus.id = orde.cust_id
ORDER BY first_name,order_details;