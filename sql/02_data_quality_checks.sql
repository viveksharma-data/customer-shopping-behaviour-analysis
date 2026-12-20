USE retail_behavior_project;

-- 1. Row count, unique Customer IDs, and total revenue check

SELECT
    COUNT(*) AS total_rows,
    COUNT(DISTINCT `Customer ID`) AS unique_customers,
    SUM(`Purchase Amount (USD)`) AS total_revenue_usd,
    MIN(`Purchase Amount (USD)`) AS min_purchase_usd,
    MAX(`Purchase Amount (USD)`) AS max_purchase_usd,
    MIN(`Age`) AS min_age,
    MAX(`Age`) AS max_age
FROM raw_customer_shopping_behavior;


-- 2. Missing values and blank-string check on key columns

SELECT
    SUM(CASE WHEN `Customer ID` IS NULL THEN 1 ELSE 0 END) AS null_customer_id,
    SUM(CASE WHEN `Age` IS NULL THEN 1 ELSE 0 END) AS null_age,
    SUM(CASE WHEN `Category` IS NULL OR TRIM(`Category`) = '' THEN 1 ELSE 0 END) AS blank_category,
    SUM(CASE WHEN `Purchase Amount (USD)` IS NULL THEN 1 ELSE 0 END) AS null_purchase_amount,
    SUM(CASE WHEN `Review Rating` IS NULL OR TRIM(CAST(`Review Rating` AS CHAR)) = '' THEN 1 ELSE 0 END) AS missing_review_rating
FROM raw_customer_shopping_behavior;


-- 3. Duplicate Customer ID check (returns rows only if duplicates exist)
SELECT
    `Customer ID`,
    COUNT(*) AS occurrence_count
FROM raw_customer_shopping_behavior
GROUP BY `Customer ID`
HAVING COUNT(*) > 1;


-- 4. Categorical consistency check (Discount Applied vs. Promo Code Used)
SELECT
    TRIM(`Discount Applied`) AS discount_applied,
    TRIM(`Promo Code Used`) AS promo_code_used,
    COUNT(*) AS row_count
FROM raw_customer_shopping_behavior
GROUP BY TRIM(`Discount Applied`), TRIM(`Promo Code Used`);


-- 5. Distinct values check for core dimensions
SELECT DISTINCT TRIM(`Category`) AS category
FROM raw_customer_shopping_behavior
ORDER BY category;

SELECT DISTINCT TRIM(`Season`) AS season
FROM raw_customer_shopping_behavior
ORDER BY season;

