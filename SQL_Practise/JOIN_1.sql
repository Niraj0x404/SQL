USE sql_store;
SELECT c.first_name,c.last_name,o.order_id,c.customer_id,c.city,state 
	FROM sql_store.orders AS o
    JOIN sql_store.customers AS c
     ON o.customer_id=c.customer_id;
     