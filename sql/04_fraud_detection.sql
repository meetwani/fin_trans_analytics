-- ================================================
-- Module 4: Fraud Detection & Risk Analysis
-- ================================================

-- Query 12: Transactions 3x Above Customer Average (Anomaly Detection)
WITH customer_avg AS (
    SELECT 
        client_id,
        AVG(CAST(REPLACE(amount, '$', '') AS FLOAT)) as avg_spend
    FROM transactions_data
    GROUP BY client_id
)
SELECT 
    t.id as transaction_id,
    t.client_id,
    t.date,
    t.amount,
    ROUND(c.avg_spend::numeric, 2) as customer_avg_spend,
    ROUND((CAST(REPLACE(t.amount, '$', '') AS FLOAT) / c.avg_spend)::numeric, 2) as times_above_avg
FROM transactions_data t
JOIN customer_avg c ON t.client_id = c.client_id
WHERE CAST(REPLACE(t.amount, '$', '') AS FLOAT) > (c.avg_spend * 3)
ORDER BY times_above_avg DESC
LIMIT 20;

-- Query 13: High Frequency Transactions in Short Time Window
WITH hourly_transactions AS (
    SELECT 
        client_id,
        DATE_TRUNC('hour', date) as hour_window,
        COUNT(id) as txn_count,
        ROUND(SUM(CAST(REPLACE(amount, '$', '') AS FLOAT))::numeric, 2) as total_spend
    FROM transactions_data
    GROUP BY client_id, DATE_TRUNC('hour', date)
)
SELECT 
    client_id,
    hour_window,
    txn_count,
    total_spend,
    RANK() OVER (ORDER BY txn_count DESC) as risk_rank
FROM hourly_transactions
WHERE txn_count > 5
ORDER BY txn_count DESC
LIMIT 20;

-- Query 14: Fraud Rate by Merchant Category
SELECT 
    m.description as merchant_category,
    COUNT(t.id) as total_transactions,
    SUM(CASE WHEN f.is_fraud = 'Yes' THEN 1 ELSE 0 END) as fraud_count,
    ROUND((SUM(CASE WHEN f.is_fraud = 'Yes' THEN 1 ELSE 0 END) * 100.0 / 
    COUNT(t.id))::numeric, 2) as fraud_rate_percentage
FROM transactions_data t
JOIN fraud_labels f ON t.id = f.transaction_id
JOIN mcc_codes m ON t.mcc = m.mcc_code
GROUP BY m.description
ORDER BY fraud_rate_percentage DESC
LIMIT 10;

-- Query 15: Customer Risk Scoring Model
WITH customer_stats AS (
    SELECT 
        t.client_id,
        COUNT(t.id) as total_transactions,
        ROUND(AVG(CAST(REPLACE(t.amount, '$', '') AS FLOAT))::numeric, 2) as avg_spend,
        SUM(CASE WHEN f.is_fraud = 'Yes' THEN 1 ELSE 0 END) as fraud_count,
        COUNT(DISTINCT DATE_TRUNC('hour', t.date)) as unique_hours
    FROM transactions_data t
    JOIN fraud_labels f ON t.id = f.transaction_id
    GROUP BY t.client_id
)
SELECT 
    client_id,
    total_transactions,
    avg_spend,
    fraud_count,
    CASE 
        WHEN fraud_count > 10 THEN 'High Risk'
        WHEN fraud_count BETWEEN 5 AND 10 THEN 'Medium Risk'
        ELSE 'Low Risk'
    END as risk_category,
    RANK() OVER (ORDER BY fraud_count DESC) as risk_rank
FROM customer_stats
ORDER BY fraud_count DESC
LIMIT 20;