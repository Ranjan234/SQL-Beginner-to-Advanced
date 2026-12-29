-- CREATE DATABASE
CREATE DATABASE customer_churn;

USE customer_churn;

select *
from bank_churn;
-- 1. Total Customers
SELECT COUNT(distinct CustomerId) AS total_customers
FROM bank_churn;

-- Avg tenure
SELECT 
    ROUND(AVG(Tenure),1) AS avg_tenure
FROM bank_churn;

-- 2. Churn customer
SELECT 
     COUNT(*) As churn_customer
FROM bank_churn
WHERE Exited = 1;

-- 3. Non-churn customer
SELECT 
     COUNT(*) As Non_churn_customer
FROM bank_churn
WHERE Exited = 0;

-- 4. Churn rate
SELECT 
    ROUND(sum(Exited) /COUNT(*) * 100 ,1) As churn_rate
FROM bank_churn;

-- 5. Churn rate by Gende
SELECT Gender,
    COUNT(*) AS total_customer,
    SUM(Exited) AS Churned_customer,
    ROUND(sum(Exited) /COUNT(*) * 100 ,1) As churn_rate
FROM bank_churn
GROUP BY Gender;

-- 6. Churn rate by activity_status.
SELECT
    CASE
       WHEN IsActiveMember = 1 THEN 'Active'
       ELSE 'Inactive'
       END AS Ativity_status,
       COUNT(*) AS total_customer,
    SUM(Exited) AS Churned_customer,
        ROUND(sum(Exited) /COUNT(*) * 100 ,1) As churn_rate
FROM bank_churn
GROUP BY Ativity_status;

-- 7. Customer by credit card status. 
SELECT
    CASE
       WHEN HasCrCard = 1 THEN 'Owned'
       ELSE 'Not Owned'
       END AS credit_card_status,
       COUNT(*) AS total_customer,
    SUM(Exited) AS Churned_customer,
        ROUND(sum(Exited) /COUNT(*) * 100 ,1) As churn_rate
FROM bank_churn
GROUP BY credit_card_status;

-- 8. Churned by Country.
SELECT Geography,
       COUNT(*) AS total_customer,
    SUM(Exited) AS Churned_customer,
        ROUND(sum(Exited) /COUNT(*) * 100 ,1) As churn_rate
FROM bank_churn
GROUP BY Geography
ORDER BY total_customer DESC;

-- 9. Churn rate by age group
SELECT 
  CASE 
    WHEN Age IN (18, 25) THEN '18-25'
    WHEN Age IN (26, 35) THEN '26-35'
    WHEN Age IN (36, 45) THEN '36-45'
    WHEN Age IN (46, 55) THEN '46-55'
    WHEN Age IN (56, 65) THEN '56-65'
    ELSE '65+' END  Age_group,
    COUNT(*) AS total_customer,
    SUM(Exited) AS Churned_customer,
        ROUND(sum(Exited) /COUNT(*) * 100 ,1) As churn_rate
FROM bank_churn
GROUP BY Age_group
ORDER BY Age_group;

-- 10. Churn rate by creditscore.
SELECT
    CASE 
    WHEN CreditScore IN (0, 400) THEN '0-400'
    WHEN CreditScore IN (401, 500) THEN '401-500'
    WHEN CreditScore IN (501, 600) THEN '501-600'
    WHEN CreditScore IN (601, 700) THEN '601-700'
    WHEN CreditScore IN (701, 800) THEN '701-800'
    ELSE '800+' END  Credit_score_bucket,
    COUNT(*) AS total_customer,
    SUM(Exited) AS Churned_customer,
        ROUND(sum(Exited) /COUNT(*) * 100 ,1) As churn_rate
FROM bank_churn
GROUP BY Credit_score_bucket
ORDER by Credit_score_bucket;