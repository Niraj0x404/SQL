SELECT * 
	FROM sql_store.customers
    -- Find customers whose first name contains either ELKA or AMBUR.
	-- WHERE first_name REGEXP 'ELKA|AMBUR';
    -- Find customers whose last name ends with either EY or ON.
    -- WHERE last_name REGEXP 'EY$|ON$';
    -- Find customers whose last name starts with MY or contains SE.
    -- WHERE last_name REGEXP '^MY|SE';
    -- Find customers whose last name contains B followed immediately by either R or U.
    -- WHERE last_name REGEXP 'B[RU]';
    WHERE last_name REGEXP 'br|bu';