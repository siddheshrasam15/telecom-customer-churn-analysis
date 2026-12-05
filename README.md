# Telecom Customer Churn Analysis

## Business Problem
Which telecom customers are most likely to be associated with churn, and which group should the company focus on first?

## Dashboard
![Telecom Customer Churn Dashboard](dashboard.png)

## Data
[Telco Customer Churn (Kaggle, blastchar)](https://www.kaggle.com/datasets/blastchar/telco-customer-churn): 7,043 customers.

## Approach
1. Cleaned and explored the data in Google Sheets.
2. Checked key results with SQL queries.
3. Built a one-page Power BI dashboard.

## Data Cleaning
11 customers had blank TotalCharges. All had tenure = 0, so they were likely not billed yet. I set the value to 0.

## Key Findings
- 26.5% of customers churned (1,869 of 7,043).
- Churned customers accounted for 30.5% of monthly charges.
- They paid 74.44 per month on average, compared with 61.27 for those who stayed.
- Churn by contract: month-to-month 42.7%, one year 11.3%, two year 2.8%.
- Churn by tenure: 0-12 months 47.4%, 13-24 months 28.7%, 25-48 months 20.4%, 49+ months 9.5%.
- Fiber optic customers had 41.9% churn.
- Month-to-month customers with tenure of 12 months or less are 28.3% of customers but 54.8% of churn.

## Recommendation
Test a one-year upgrade offer on part of the month-to-month customers with tenure of 12 months or less. Compare their churn and revenue with a similar group that gets no offer.

## Limitations
- These results show associations, not proof of cause.
- The cost of an offer has not been analysed.
- No predictive model has been built.

## Files
| File | Description |
|---|---|
| [telecom_churn_analysis.xlsx](telecom_churn_analysis.xlsx) | Raw data, cleaned data, cleaning log and findings |
| [churn_analysis.sql](churn_analysis.sql) | SQL queries |
| [telecom_churn_dashboard.pbix](telecom_churn_dashboard.pbix) | Power BI dashboard |
| [dashboard.png](dashboard.png) | Dashboard screenshot |

## Tools
Google Sheets, SQL (SQLite), Power BI
