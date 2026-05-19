-- ================================================
-- Module 3: Cohort & Retention Analysis
-- ================================================

-- Query 9: 30/60/90 Day Inactive Customers
WITH last_transaction AS (
    SELECT 
        client_id,
        MAX(date) as last_txn_date
    FROM transactions_data
    GROUP BY client_id
)
SELECT 
    client_id,
    last_txn_date,
    CASE 
        WHEN last_txn_date < NOW() - INTERVAL '90 days' THEN '90+ Days Inactive'
        WHEN last_txn_date < NOW() - INTERVAL '60 days' THEN '60-90 Days Inactive'
        WHEN last_txn_date < NOW() - INTERVAL '30 days' THEN '30-60 Days Inactive'
        ELSE 'Active'
    END as activity_status
FROM last_transaction
ORDER BY last_txn_date ASC;

-- Query 10: Monthly Cohort Retention
WITH first_transaction AS (
    SELECT 
        client_id,
        DATE_TRUNC('month', MIN(date)) as cohort_month
    FROM transactions_data
    GROUP BY client_id
),
monthly_activity AS (
    SELECT 
        t.client_id,
        f.cohort_month,
        DATE_TRUNC('month', t.date) as activity_month
    FROM transactions_data t
    JOIN first_transaction f ON t.client_id = f.client_id
)
SELECT 
    cohort_month,
    activity_month,
    COUNT(DISTINCT client_id) as active_customers
FROM monthly_activity
GROUP BY cohort_month, activity_month
ORDER BY cohort_month, activity_month;

-- Query 11: Customer Lifetime Value by Cohort
WITH first_transaction AS (
    SELECT 
        client_id,
        DATE_TRUNC('month', MIN(date)) as cohort_month
    FROM transactions_data
    GROUP BY client_id
)
SELECT 
    f.cohort_month,
    COUNT(DISTINCT t.client_id) as total_customers,
    ROUND(SUM(CAST(REPLACE(t.amount, '$', '') AS FLOAT))::numeric, 2) as total_revenue,
    ROUND(AVG(CAST(REPLACE(t.amount, '$', '') AS FLOAT))::numeric, 2) as avg_spend_per_transaction,
    ROUND((SUM(CAST(REPLACE(t.amount, '$', '') AS FLOAT)) / 
    COUNT(DISTINCT t.client_id))::numeric, 2) as clv_per_customer
FROM transactions_data t
JOIN first_transaction f ON t.client_id = f.client_id
GROUP BY f.cohort_month
ORDER BY f.cohort_month;