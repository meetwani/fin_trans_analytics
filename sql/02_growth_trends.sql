-- ================================================
-- Module 2: Growth & Trends Analysis
-- ================================================

-- Query 5: Month over Month Transaction Volume Growth
WITH monthly_volume AS (
    SELECT 
        DATE_TRUNC('month', date) as month,
        COUNT(id) as total_transactions,
        ROUND(SUM(CAST(REPLACE(amount, '$', '') AS FLOAT))::numeric, 2) as total_revenue
    FROM transactions_data
    GROUP BY DATE_TRUNC('month', date)
)
SELECT 
    month,
    total_transactions,
    total_revenue,
    LAG(total_transactions) OVER (ORDER BY month) as prev_month_transactions,
    ROUND(((total_transactions - LAG(total_transactions) OVER (ORDER BY month)) * 100.0 / 
    LAG(total_transactions) OVER (ORDER BY month))::numeric, 2) as growth_percentage
FROM monthly_volume
ORDER BY month;

-- Query 6: Peak Transaction Hours
SELECT 
    EXTRACT(HOUR FROM date) as hour_of_day,
    COUNT(id) as total_transactions,
    ROUND(SUM(CAST(REPLACE(amount, '$', '') AS FLOAT))::numeric, 2) as total_spend
FROM transactions_data
GROUP BY EXTRACT(HOUR FROM date)
ORDER BY total_transactions DESC;

-- Query 7: Top 10 Merchant Cities by Revenue
SELECT 
    merchant_city,
    merchant_state,
    COUNT(id) as total_transactions,
    ROUND(SUM(CAST(REPLACE(amount, '$', '') AS FLOAT))::numeric, 2) as total_revenue
FROM transactions_data
WHERE merchant_city IS NOT NULL
GROUP BY merchant_city, merchant_state
ORDER BY total_revenue DESC
LIMIT 10;

-- Query 8: Yearly Revenue Trend
SELECT 
    EXTRACT(YEAR FROM date) as year,
    COUNT(id) as total_transactions,
    ROUND(SUM(CAST(REPLACE(amount, '$', '') AS FLOAT))::numeric, 2) as total_revenue,
    ROUND(AVG(CAST(REPLACE(amount, '$', '') AS FLOAT))::numeric, 2) as avg_transaction_value
FROM transactions_data
GROUP BY EXTRACT(YEAR FROM date)
ORDER BY year;