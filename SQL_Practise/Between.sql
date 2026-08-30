SELECT * 
	FROM sql_store.customers
    -- WHERE points>=1000 AND points<3000;
    -- WHERE points BETWEEN 1000 AND 3000; -- inclusive of 3000
    WHERE birth_date BETWEEN '1990-01-01' AND '2000-01-01';
    -- In SQL, use single quotes ' ' mainly when you are writing a value as text or a date/time.