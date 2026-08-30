-- where---to filter data.
SELECT * 
	FROM sql_store.customers
    -- WHERE (points>3000)
    -- WHERE (points>=3000) 
	WHERE birth_date <'1990-01-27'
	-- WHERE (points<=3000)
    -- WHERE STATE='VA'
    -- WHERE (points!=3000) Not equal to
    -- WHERE (points<>3000) -- Not equal to
       