SELECT * 
	FROM sql_store.customers
    -- WHERE last_name LIKE 'b%';
    -- WHERE last_name LIKE 'brush%';
    -- WHERE last_name LIKE '%b%';
    -- WHERE last_name LIKE '%y';
    -- WHERE last_name LIKE '_y';
    -- WHERE last_name LIKE '_____y';
    WHERE address LIKE '%trail%' 
		OR address LIKE '%avenue%'
        OR phone LIKE '%9';
        -- OR phone NOT LIKE '%9';
   -- % any number of character
-- 	_single character  