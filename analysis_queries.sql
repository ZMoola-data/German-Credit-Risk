SELECT 
    c.job_category,
    c.housing_status,
    COUNT(c.customer_id) as total_applicants,
    ROUND(AVG(o.credit_amount), 2) as avg_credit_requested,
    ROUND(AVG(o.duration_months), 1) as avg_loan_duration
FROM customer_profiles c
JOIN credit_origination o ON c.customer_id = o.customer_id
GROUP BY c.job_category, c.housing_status
ORDER BY avg_credit_requested DESC;


WITH LiquidityProfile AS (
    SELECT 
        customer_id,
        CASE 
            WHEN saving_account_status IN ('rich', 'quite rich') THEN 'High Liquidity'
            WHEN saving_account_status = 'moderate' THEN 'Moderate Liquidity'
            ELSE 'Low/No Liquidity'
        END as savings_tier
    FROM financial_assets
)
SELECT 
    l.savings_tier,
    COUNT(o.loan_id) as total_loans,
    ROUND(AVG(o.credit_amount), 2) as avg_credit_amount,
    MAX(o.credit_amount) as max_credit_requested
FROM LiquidityProfile l
JOIN credit_origination o ON l.customer_id = o.customer_id
GROUP BY l.savings_tier
ORDER BY avg_credit_amount DESC;


WITH PurposeMetrics AS (
    SELECT 
        o.loan_id,
        o.customer_id,
        o.purpose,
        o.credit_amount,
        ROUND(AVG(o.credit_amount) OVER (PARTITION BY o.purpose), 2) as avg_purpose_amount
    FROM credit_origination o
)
SELECT 
    loan_id,
    customer_id,
    purpose,
    credit_amount,
    avg_purpose_amount,
    ROUND((credit_amount / avg_purpose_amount), 2) as spike_factor
FROM PurposeMetrics
WHERE credit_amount > (avg_purpose_amount * 2) 
ORDER BY spike_factor DESC;


CREATE VIEW high_risk_applications AS
SELECT 
    c.customer_id,
    c.age,
    c.job_category,
    f.saving_account_status,
    o.credit_amount,
    o.purpose
FROM customer_profiles c
JOIN financial_assets f ON c.customer_id = f.customer_id
JOIN credit_origination o ON c.customer_id = o.customer_id
WHERE f.saving_account_status IN ('little', 'NA')
  AND o.credit_amount > 5000;