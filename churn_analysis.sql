-- 1. Total customers
SELECT COUNT(*) AS total_customers
FROM Churn;

-- 2. Churned customers
SELECT COUNT(*) AS churned_customers
FROM Churn
WHERE Churn = 'Yes';

-- 3. Overall churn rate
SELECT ROUND(100.0 * SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) / COUNT(*), 2) AS churn_rate_pct
FROM Churn;

-- 4. Churn by contract type
SELECT Contract,
       COUNT(*) AS total_customers,
       SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS churned,
       ROUND(100.0 * SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) / COUNT(*), 2) AS churn_rate_pct
FROM Churn
GROUP BY Contract
ORDER BY churn_rate_pct DESC;

-- 5. High-risk group: month-to-month, tenure 12 months or less
SELECT COUNT(*) AS group_customers,
       SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS group_churned,
       ROUND(100.0 * SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) / COUNT(*), 2) AS churn_rate_pct
FROM Churn
WHERE Contract = 'Month-to-month'
  AND CAST(tenure AS INTEGER) <= 12;
