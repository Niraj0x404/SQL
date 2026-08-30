SELECT * 
	FROM sql_store.customers
    -- WHERE last_name LIKE '%field%';
    -- WHERE last_name REGEXP 'field';
   --  WHERE last_name REGEXP 'field$';
   -- WHERE last_name REGEXP 'field|mac';
   -- WHERE last_name REGEXP 'field|mac|rose';
   -- WHERE last_name REGEXP '^field|mac|rose';
  --  WHERE last_name REGEXP 'field|mac|rose$';
   -- WHERE last_name REGEXP '[gim]e';
   -- WHERE last_name REGEXP 'e[gim]';
   -- WHERE last_name REGEXP 'e[a-h]';
   WHERE last_name REGEXP '[a-h]e';
-- ^ → beginning of the string
-- $ -> End with the string 
-- | logical or
-- []abcd
-- [a-h]a to h  