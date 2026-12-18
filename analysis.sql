-- Telco Customer Churn Analysis
-- Database: SQLite | Table: customers (7,043 rows)

-- 0a. Data check: are all customer IDs unique?
SELECT COUNT(*) AS total_rows,
       COUNT(DISTINCT customerID) AS unique_customers
FROM customers;

-- 0b. Data check: how many customers have a missing TotalCharges?
-- (11 customers, all new with tenure 0, so no charges yet)
SELECT COUNT(*) AS missing_total_charges
FROM customers
WHERE TotalCharges IS NULL;


-- 1. Overall churn rate
SELECT
  COUNT(*) AS total,
  SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS lost,
  ROUND(100.0 * SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) / COUNT(*), 1) AS churn_rate
FROM customers;


-- 2. Churn rate by contract type
SELECT
  Contract,
  COUNT(*) AS total,
  ROUND(100.0 * SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) / COUNT(*), 1) AS churn_rate
FROM customers
GROUP BY Contract
ORDER BY churn_rate DESC;


-- 3. Average monthly charge by contract type
SELECT
  Contract,
  ROUND(AVG(MonthlyCharges), 2) AS avg_monthly
FROM customers
GROUP BY Contract;


-- 4. Average monthly charge: customers who left vs stayed
SELECT
  Churn,
  ROUND(AVG(MonthlyCharges), 2) AS avg_monthly
FROM customers
GROUP BY Churn;


-- 5. Churn rate by internet service
SELECT
  InternetService,
  COUNT(*) AS total,
  ROUND(100.0 * SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) / COUNT(*), 1) AS churn_rate
FROM customers
GROUP BY InternetService
ORDER BY churn_rate DESC;


-- 6. Fiber optic customers: churn rate by tech support
SELECT
  TechSupport,
  COUNT(*) AS total,
  ROUND(100.0 * SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) / COUNT(*), 1) AS churn_rate
FROM customers
WHERE InternetService = 'Fiber optic'
GROUP BY TechSupport
ORDER BY churn_rate DESC;
