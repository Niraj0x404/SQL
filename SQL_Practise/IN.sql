SELECT * 
	FROM sql_store.customers
    -- WHERE state='VA' OR state='co' OR state='TN';
    -- WHERE state IN('VA','FL','GA')
    WHERE state NOT IN('VA','FL','GA')