SELECT 
    store_id,
    SUM(CASE WHEN inventory_level < 100 THEN 1 ELSE 0 END) AS low_stock_records,
    SUM(CASE WHEN inventory_level > 400 THEN 1 ELSE 0 END) AS overstock_records
FROM retail_inventory
GROUP BY store_id
ORDER BY store_id;