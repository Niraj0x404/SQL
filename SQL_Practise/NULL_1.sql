SELECT * 
	FROM sql_store.orders
    -- Find all orders that have not been shipped yet.
    WHERE shipped_date IS NULL;