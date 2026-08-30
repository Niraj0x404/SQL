SELECT o.order_id,p.product_id,o.quantity,o.unit_price 
	FROM sql_store.order_items AS o
	JOIN sql_store.products AS p
    ON o.product_id=p.product_id
    ORDER BY order_id ASC;
