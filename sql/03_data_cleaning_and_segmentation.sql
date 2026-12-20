USE retail_behavior_project;

-- 1. Create clean staging view with standardized snake_case columns and segments

CREATE OR REPLACE VIEW vw_clean_shopping_behavior AS
WITH deduplicated_customers AS (
    SELECT
        `Customer ID` AS customer_id,
        `Age` AS age,
        TRIM(`Gender`) AS gender,
        TRIM(`Item Purchased`) AS item_purchased,
        TRIM(`Category`) AS category,
        CAST(`Purchase Amount (USD)` AS DECIMAL(10, 2)) AS purchase_amount_usd,
        TRIM(`Location`) AS location,
        TRIM(`Size`) AS size,
        TRIM(`Color`) AS color,
        TRIM(`Season`) AS season,
        CAST(NULLIF(TRIM(`Review Rating`), '') AS DECIMAL(3, 1)) AS review_rating,
        CASE WHEN NULLIF(TRIM(`Review Rating`), '') IS NULL THEN 1 ELSE 0 END AS is_rating_missing,
        TRIM(`Subscription Status`) AS subscription_status,
        TRIM(`Shipping Type`) AS shipping_type,
        TRIM(`Discount Applied`) AS discount_applied,
        TRIM(`Promo Code Used`) AS promo_code_used,
        `Previous Purchases` AS previous_purchases,
        TRIM(`Payment Method`) AS payment_method,
        TRIM(`Frequency of Purchases`) AS frequency_of_purchases,
        ROW_NUMBER() OVER (
            PARTITION BY `Customer ID`
            ORDER BY `Customer ID`
        ) AS row_num
    FROM raw_customer_shopping_behavior
    WHERE `Customer ID` IS NOT NULL
      AND `Purchase Amount (USD)` > 0
      AND `Age` BETWEEN 18 AND 100
)
SELECT
    customer_id,
    age,
    CASE
        WHEN age BETWEEN 18 AND 25 THEN '18-25'
        WHEN age BETWEEN 26 AND 35 THEN '26-35'
        WHEN age BETWEEN 36 AND 50 THEN '36-50'
        ELSE '51-70'
    END AS age_group,
    gender,
    item_purchased,
    category,
    purchase_amount_usd,
    location,
    size,
    color,
    season,
    review_rating,
    is_rating_missing,
    subscription_status,
    shipping_type,
    discount_applied,
    promo_code_used,
    previous_purchases,
    CASE
        WHEN previous_purchases = 1 THEN 'New (1)'
        WHEN previous_purchases BETWEEN 2 AND 10 THEN 'Returning (2-10)'
        WHEN previous_purchases BETWEEN 11 AND 25 THEN 'Loyal (11-25)'
        ELSE 'VIP (26+)'
    END AS loyalty_tier,
    payment_method,
    frequency_of_purchases
FROM deduplicated_customers
WHERE row_num = 1;


-- 2. Verify clean view totals (expected: 3900 rows, 233081.00 revenue, 59.76 AOV, 37 missing ratings)
SELECT
    COUNT(*) AS total_rows,
    SUM(purchase_amount_usd) AS total_revenue_usd,
    ROUND(AVG(purchase_amount_usd), 2) AS avg_order_value_usd,
    SUM(is_rating_missing) AS missing_ratings
FROM vw_clean_shopping_behavior;

