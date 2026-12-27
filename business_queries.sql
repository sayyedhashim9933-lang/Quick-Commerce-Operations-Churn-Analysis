USE quick_commerce_db;

-- Query 1: Late Delivery ki wajah se kitna Revenue Risk par hai
SELECT 
    r.Customer_Segment,
    COUNT(o.order_id) AS total_orders,
    SUM(o.is_late) AS late_orders,
    ROUND((SUM(o.is_late) * 100.0) / COUNT(o.order_id), 2) AS late_delivery_pct,
    ROUND(SUM(CASE WHEN o.is_late = 1 THEN o.order_amount ELSE 0 END), 2) AS revenue_at_risk
FROM cleaned_orders o
JOIN customer_rfm r ON o.customer_id = r.customer_id
GROUP BY r.Customer_Segment
ORDER BY revenue_at_risk DESC;

-- Query 2: Har City ke Top 2 Worst Performing Dark Stores
WITH StoreMetrics AS (
    SELECT 
        city,
        store_id,
        ROUND(AVG(delivery_time_mins), 1) AS avg_delivery_mins,
        DENSE_RANK() OVER(PARTITION BY city ORDER BY AVG(delivery_time_mins) DESC) AS delay_rank
    FROM cleaned_orders
    GROUP BY city, store_id
)
SELECT city, store_id, avg_delivery_mins
FROM StoreMetrics
WHERE delay_rank <= 2;
