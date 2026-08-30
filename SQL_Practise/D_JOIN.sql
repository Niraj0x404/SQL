SELECT *
	FROM sql_store.order_items AS o
    JOIN sql_inventory.products AS p
    ON o.product_id=p.product_id;