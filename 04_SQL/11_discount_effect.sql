SELECT 
    discount,
    COUNT(*) AS records,
    ROUND(AVG(units_sold), 1) AS avg_units_sold
FROM retail_inventory
GROUP BY discount
ORDER BY discount;
