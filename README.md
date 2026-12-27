# Quick-Commerce Operations & Customer Churn Analysis

## Business Problem
Analyzed 5,000 quick-commerce orders (₹40.34 Lakhs revenue) across Mumbai, Bangalore, Delhi, and Pune to quantify revenue leakage from late deliveries (>15 mins) and identify high-value customers at risk of churning.

## Tech Stack
- **Python (Pandas, NumPy, Matplotlib):** Data cleaning, SLA breach flagging, RFM Customer Segmentation, and 4-panel executive dashboard visualization.
- **MySQL Workbench (Joins, CTEs, Window Functions):** Quantified segment-wise revenue at risk and ranked top delayed dark stores per city.

## Executive Dashboard
![Dashboard](dashboard_preview.png)

## Key Insights & Recommendations
- **Customer Churn Risk:** Out of 848 active customers, **172 are At-Risk High-Value** customers facing >15 min deliveries (overall late delivery rate: **42.5%**).
- **Revenue Protection:** VIP Loyal and At-Risk High-Value tiers account for over ₹11.8 Lakhs in at-risk revenue due to SLA breaches.
- **Actionable Recommendation:** Reallocate delivery partners during peak hours to the top 2 delayed dark stores in each city (such as Store_01 in Bangalore and Mumbai) to bring delivery times under the 15-minute SLA.
