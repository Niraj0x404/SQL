-- USE sql_store;
SELECT 
	first_name,
	last_name,
    points,
    points*10+100 As Alias,
    points+100+1000 AS discount_factor,
     points+100*1000 AS 'discount factor'
FROM customers
-- WHERE customer_id=1
-- order by first_name