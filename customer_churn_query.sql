use churndb;

select * from customer_churn;
# 1. Total customer in table

select count(*) from customer_churn;

# 2. Total churned customer

select count(*) as churned_customer from customer_churn
where churn = 'Yes';

# 3. churned customer percentage

select round(sum(case when churn = 'Yes'
 then 1 else 0 end)*100/count(*),2) as churn_rate
from customer_churn;

# 4. churn by contract type

SELECT
    Contract_Type,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END)
        AS churned_customers,
    ROUND(
        SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END)
        * 100.0 / COUNT(*), 2
    ) AS churn_rate
FROM customer_churn
GROUP BY Contract_Type
ORDER BY churn_rate DESC;

# 5. churn by internet service

select internet_service,count(*) as churned_customer from customer_churn
where churn = 'Yes'
group by internet_service
order by 2 desc;

# 6. Churn by state

select state,count(*) as churned_customer from customer_churn
where churn = 'Yes'
group by state
order by 2 desc;

# 7. total customer by payment method

select payment_method,count(*) as Total_customer from customer_churn
group by payment_method;

# 8. Total customer by subscription type

select subscription_type,count(*) as Total_customer from customer_churn
group by subscription_type;

# 9. Highest Revenue state

select state,round(sum(total_charges),2) as state_charges
from customer_churn
group by state
order by 2 desc;

# 10. Avg monthly charges by contract

select contract_type,avg(monthly_charges) as avg_charges
from customer_churn
group by contract_type
order by 2 desc;

# 11 Senior citizen churned out

select senior_citizen, count(*) from customer_churn
where churn = 'Yes'
group by senior_citizen;

# 12. Top 10 High value customer

select customer_name,customer_value from customer_churn
order by customer_value desc
limit 10;

# 13. customer without tech support

select * from customer_churn
where tech_support = 'No';

select count(*) from customer_churn
where tech_support = 'No';
 
 









