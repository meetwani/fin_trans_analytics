-- ================================================
-- Module 1: Customer Behaviour Analysis
-- ================================================

-- Query 1: Top 10 Customers by Total Spend
SELECT 
    t.client_id,
    u.current_age,
    u.gender,
    COUNT(t.id) as total_transactions,
    SUM(CAST(REPLACE(t.amount, '$', '') AS FLOAT)) as total_spend
FROM transactions_data t
JOIN users_data u ON t.client_id = u.id
GROUP BY t.client_id, u.current_age, u.gender
ORDER BY total_spend DESC
LIMIT 10;

-- Query 2: Average Spend by Age Group
SELECT 
    CASE 
        WHEN u.current_age BETWEEN 18 AND 25 THEN '18-25'
        WHEN u.current_age BETWEEN 26 AND 35 THEN '26-35'
        WHEN u.current_age BETWEEN 36 AND 45 THEN '36-45'
        WHEN u.current_age BETWEEN 46 AND 60 THEN '46-60'
        ELSE '60+'
    END as age_group,
    COUNT(t.id) as total_transactions,
    ROUND(AVG(CAST(REPLACE(t.amount, '$', '') AS FLOAT))::numeric, 2) as avg_spend
FROM transactions_data t
JOIN users_data u ON t.client_id = u.id
GROUP BY age_group
ORDER BY avg_spend DESC;

-- Query 3: Top Merchant Categories by Spend
SELECT 
    m.description as merchant_category,
    COUNT(t.id) as total_transactions,
    ROUND(SUM(CAST(REPLACE(t.amount, '$', '') AS FLOAT))::numeric, 2) as total_spend
FROM transactions_data t
JOIN mcc_codes m ON t.mcc = m.mcc_code
GROUP BY m.description
ORDER BY total_spend DESC
LIMIT 10;

-- Query 4: Month over Month Spend per Customer (Window Function)
WITH monthly_spend AS (
    SELECT 
        client_id,
        DATE_TRUNC('month', date) as month,
        SUM(CAST(REPLACE(amount, '$', '') AS FLOAT)) as total_spend
    FROM transactions_data
    GROUP BY client_id, DATE_TRUNC('month', date)
)
SELECT 
    client_id,
    month,
    ROUND(total_spend::numeric, 2) as total_spend,
    ROUND(LAG(total_spend) OVER (PARTITION BY client_id ORDER BY month)::numeric, 2) as prev_month_spend,
    ROUND((total_spend - LAG(total_spend) OVER (PARTITION BY client_id ORDER BY month))::numeric, 2) as spend_change
FROM monthly_spend
ORDER BY client_id, month
LIMIT 20;