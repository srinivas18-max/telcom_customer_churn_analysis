-- =====================================================
-- Telco Customer Churn Analysis - SQL Queries
-- Database: SQLite | Table: telco
-- =====================================================

-- Q1: Overall churn rate
SELECT
    COUNT(*) AS total_customers,
    SUM(ChurnFlag) AS churned_customers,
    ROUND(AVG(ChurnFlag) * 100, 2) AS churn_rate_pct
FROM telco;

-- Q2: Churn rate by contract type
SELECT
    Contract,
    COUNT(*) AS customers,
    SUM(ChurnFlag) AS churned,
    ROUND(AVG(ChurnFlag) * 100, 2) AS churn_rate_pct
FROM telco
GROUP BY Contract
ORDER BY churn_rate_pct DESC;

-- Q3: Churn rate by tenure group
SELECT
    CASE
        WHEN tenure <= 12 THEN '0-12 months'
        WHEN tenure <= 24 THEN '13-24 months'
        WHEN tenure <= 48 THEN '25-48 months'
        ELSE '49+ months'
    END AS tenure_group,
    COUNT(*) AS customers,
    ROUND(AVG(ChurnFlag) * 100, 2) AS churn_rate_pct
FROM telco
GROUP BY tenure_group
ORDER BY MIN(tenure);

-- Q4: Churn rate by internet service
SELECT
    InternetService,
    COUNT(*) AS customers,
    ROUND(AVG(ChurnFlag) * 100, 2) AS churn_rate_pct,
    ROUND(AVG(MonthlyCharges), 2) AS avg_monthly_charge
FROM telco
GROUP BY InternetService
ORDER BY churn_rate_pct DESC;

-- Q5: Churn rate by payment method
SELECT
    PaymentMethod,
    COUNT(*) AS customers,
    ROUND(AVG(ChurnFlag) * 100, 2) AS churn_rate_pct
FROM telco
GROUP BY PaymentMethod
ORDER BY churn_rate_pct DESC;

-- Q6: Effect of tech support and online security on churn
SELECT
    TechSupport,
    OnlineSecurity,
    COUNT(*) AS customers,
    ROUND(AVG(ChurnFlag) * 100, 2) AS churn_rate_pct
FROM telco
WHERE InternetService != 'No'
GROUP BY TechSupport, OnlineSecurity
ORDER BY churn_rate_pct DESC;

-- Q7: Monthly revenue by churn status
SELECT
    Churn,
    COUNT(*) AS customers,
    ROUND(AVG(MonthlyCharges), 2) AS avg_monthly_charge,
    ROUND(SUM(MonthlyCharges), 2) AS total_monthly_revenue
FROM telco
GROUP BY Churn;

-- Q8: High-risk segment (month-to-month, fiber optic, tenure <= 12 months)
SELECT
    COUNT(*) AS customers,
    ROUND(AVG(ChurnFlag) * 100, 2) AS churn_rate_pct
FROM telco
WHERE Contract = 'Month-to-month'
  AND InternetService = 'Fiber optic'
  AND tenure <= 12;