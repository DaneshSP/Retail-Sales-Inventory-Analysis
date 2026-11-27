SELECT 
    product_id,
    SUM(units_sold) AS total_units_sold,
    ROUND(AVG(inventory_level), 0) AS avg_inventory
FROM retail_inventory
GROUP BY product_id
ORDER BY total_units_sold DESC;