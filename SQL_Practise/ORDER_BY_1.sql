SELECT * ,quantity*unit_price AS Total_Price
	FROM sql_store.order_items
    WHERE order_id =2
    -- ORDER BY quantity*unit_price DESC;
    ORDER BY Total_price DESC;
    -- Find all order items where order_id is 2, and sort the results by product_id in ascending order.