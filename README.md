## Telecom Customer Churn Analysis

## Business Problem
Which telecom customers are most likely to be associated with churn, and which group should the company focus on first?

## Data
[Telco Customer Churn (Kaggle, blastchar)](https://www.kaggle.com/datasets/blastchar/telco-customer-churn): 7,043 customers.

## Data Cleaning
11 customers had blank TotalCharges. All had tenure = 0, so they were likely not billed yet. I set the value to 0.

## Key Findings
- 26.5% of customers churned (1,869 of 7,043).
- Churned customers accounted for 30.5% of monthly charges.
- They paid 74.44 per month on average, compared with 61.27 for those who stayed.
- Churn by contract: month-to-month 42.7%, one year 11.3%, two year 2.8%.
- Month-to-month customers with tenure of 12 months or less are 28.3% of customers but 54.8% of churn.

## Recommendation
Test a one-year upgrade offer on new month-to-month customers. Compare their churn and revenue with a similar group that gets no offer.

## Limitations
These results show associations, not proof of cause. The cost of an offer has not been analysed.

## Tools
- Google Sheets: data cleaning and initial analysis ([workbook](telecom_churn_analysis.xlsx))
- SQL (SQLite): checked key results with queries ([SQL file](churn_analysis.sql))
- Next: Power BI dashboard
