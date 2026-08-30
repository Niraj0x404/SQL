SELECT * 
	FROM sql_store.customers
    -- WHERE phone IS NULL;
    WHERE phone IS NOT NULL;