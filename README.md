# 💳 Financial Transaction SQL Analytics

## 📌 Project Overview
Advanced SQL Analytics on **1M+ real-world financial transactions** to uncover insights across Customer Behaviour, Growth Trends, Cohort Retention, and Fraud Detection — directly aligned with fintech analytics use cases.

## 🗄️ Dataset
- **Source:** Kaggle — Financial Transactions Dataset
- **Size:** 1,048,575 transactions across 2,000 customers
- **Tables:** transactions_data, users_data, cards_data, fraud_labels, mcc_codes

## 🛠️ Tech Stack
- **Database:** PostgreSQL 18
- **Language:** Advanced SQL (CTEs, Window Functions, Cohort Analysis)
- **Visualization:** Power BI
- **Python:** Data preprocessing scripts

## 📊 Analysis Modules

### Module 1 — Customer Behaviour
- Top 10 customers by total spend
- Average spend by age group (CASE WHEN)
- Top merchant categories by revenue
- Month-over-Month spend trend per customer (LAG Window Function)

### Module 2 — Growth & Trends
- Month-over-Month transaction volume growth
- Peak transaction hours analysis
- Top 10 merchant cities by revenue
- Yearly revenue trend analysis

### Module 3 — Cohort & Retention
- 30/60/90 day inactive customer segmentation
- Monthly cohort retention analysis
- Customer Lifetime Value (CLV) by cohort

### Module 4 — Fraud Detection
- Anomaly detection — transactions 3x above customer average
- High frequency account flagging (suspicious activity)
- Fraud rate by merchant category
- Customer risk scoring model (High/Medium/Low Risk)

## 🔑 Advanced SQL Concepts Used
| Concept | Usage |
|---|---|
| CTEs (WITH clause) | Cohort analysis, multi-step logic |
| Window Functions | LAG(), RANK(), ROW_NUMBER() |
| CASE WHEN | Risk scoring, age segmentation |
| Subqueries | Anomaly detection |
| JOINs | Multi-table analysis |
| DATE Functions | MoM trends, cohort analysis |

## 📁 Project Structure

📁 fin_trans_analytics
├── 📁 sql/
│   ├── 01_customer_behaviour.sql
│   ├── 02_growth_trends.sql
│   ├── 03_cohort_retention.sql
│   └── 04_fraud_detection.sql
├── convert.py
├── convert_mcc.py
├── mcc_codes.csv
└── users_data.csv

## 💡 Key Insights
- **Money Transfer & Grocery** are top revenue-generating merchant categories
- **Fraud Rate: 0.15%** across 1M+ transactions
- **Equal gender distribution** (50/50) across all transaction types
- High-risk accounts identified through frequency and amount anomaly detection