USE retail_behavior_project;

-- ==========================================
-- A. REVENUE & CATEGORY PERFORMANCE
-- ==========================================

-- A1. Category contribution to revenue, share (%), orders, and AOV
SELECT
    category,
    COUNT(*) AS total_orders,
    SUM(purchase_amount_usd) AS total_revenue_usd,
    ROUND(100.0 * SUM(purchase_amount_usd) / SUM(SUM(purchase_amount_usd)) OVER (), 2) AS revenue_share_pct,
    ROUND(AVG(purchase_amount_usd), 2) AS avg_order_value_usd
FROM vw_clean_shopping_behavior
GROUP BY category
ORDER BY total_revenue_usd DESC;

-- A2. Top items by total revenue and AOV
SELECT
    category,
    item_purchased,
    COUNT(*) AS total_orders,
    SUM(purchase_amount_usd) AS total_revenue_usd,
    ROUND(AVG(purchase_amount_usd), 2) AS avg_order_value_usd
FROM vw_clean_shopping_behavior
GROUP BY category, item_purchased
ORDER BY total_revenue_usd DESC
LIMIT 10;

-- A3. Seasonal shifts in order volume and spending (revenue + AOV)
SELECT
    season,
    COUNT(*) AS total_orders,
    SUM(purchase_amount_usd) AS total_revenue_usd,
    ROUND(AVG(purchase_amount_usd), 2) AS avg_order_value_usd
FROM vw_clean_shopping_behavior
GROUP BY season
ORDER BY total_revenue_usd DESC;

-- A4. Top locations by order volume and spending (revenue + AOV)
SELECT
    location,
    COUNT(*) AS total_orders,
    SUM(purchase_amount_usd) AS total_revenue_usd,
    ROUND(AVG(purchase_amount_usd), 2) AS avg_order_value_usd
FROM vw_clean_shopping_behavior
GROUP BY location
ORDER BY total_revenue_usd DESC
LIMIT 10;

-- ==========================================
-- B. PROMOTIONAL & DISCOUNT EFFECTIVENESS
-- ==========================================

-- B1. Discounted vs. non-discounted AOV, revenue, and repeat purchase history
SELECT
    discount_applied,
    COUNT(*) AS total_orders,
    ROUND(100.0 * COUNT(*) / SUM(COUNT(*)) OVER (), 2) AS order_share_pct,
    SUM(purchase_amount_usd) AS total_revenue_usd,
    ROUND(AVG(purchase_amount_usd), 2) AS avg_order_value_usd,
    ROUND(AVG(previous_purchases), 2) AS avg_previous_purchases
FROM vw_clean_shopping_behavior
GROUP BY discount_applied
ORDER BY total_orders DESC;

-- B2. Check if Discount Applied and Promo Code Used match 100% row-for-row
SELECT
    discount_applied,
    promo_code_used,
    COUNT(*) AS row_count
FROM vw_clean_shopping_behavior
GROUP BY discount_applied, promo_code_used;

SELECT
    COUNT(*) AS mismatched_rows
FROM vw_clean_shopping_behavior
WHERE discount_applied <> promo_code_used;

-- ==========================================
-- C. SUBSCRIPTION & CUSTOMER LOYALTY
-- ==========================================

-- C1. Subscribed vs. non-subscribed spend, past purchases, and loyalty tier mix
SELECT
    subscription_status,
    COUNT(*) AS customer_count,
    ROUND(100.0 * COUNT(*) / SUM(COUNT(*)) OVER (), 2) AS share_pct,
    SUM(purchase_amount_usd) AS total_revenue_usd,
    ROUND(AVG(purchase_amount_usd), 2) AS avg_order_value_usd,
    ROUND(AVG(previous_purchases), 2) AS avg_previous_purchases
FROM vw_clean_shopping_behavior
GROUP BY subscription_status
ORDER BY customer_count DESC;

-- C2. Purchase frequency breakdown by subscription status
SELECT
    subscription_status,
    frequency_of_purchases,
    COUNT(*) AS customer_count
FROM vw_clean_shopping_behavior
GROUP BY subscription_status, frequency_of_purchases
ORDER BY subscription_status, customer_count DESC;

-- C3. Subscription status by gender (checking the 0.00% female vs. male split)
SELECT
    gender,
    subscription_status,
    COUNT(*) AS customer_count,
    ROUND(100.0 * COUNT(*) / SUM(COUNT(*)) OVER (PARTITION BY gender), 2) AS pct_within_gender
FROM vw_clean_shopping_behavior
GROUP BY gender, subscription_status
ORDER BY gender, subscription_status;

-- ==========================================
-- D. CUSTOMER SATISFACTION & OPERATIONAL DRIVERS
-- ==========================================

-- D1. Overall rating summary & missing count (baseline avg is 3.75)
SELECT
    COUNT(*) AS total_rows,
    COUNT(review_rating) AS rated_rows,
    SUM(is_rating_missing) AS missing_ratings,
    ROUND(AVG(review_rating), 2) AS avg_rating_rated_only
FROM vw_clean_shopping_behavior;

-- D2. Average rating by Category, Shipping Type, and Payment Method
SELECT
    category,
    COUNT(review_rating) AS rated_orders,
    ROUND(AVG(review_rating), 2) AS avg_rating
FROM vw_clean_shopping_behavior
GROUP BY category
ORDER BY avg_rating ASC;

SELECT
    shipping_type,
    COUNT(review_rating) AS rated_orders,
    ROUND(AVG(review_rating), 2) AS avg_rating
FROM vw_clean_shopping_behavior
GROUP BY shipping_type
ORDER BY avg_rating ASC;

SELECT
    payment_method,
    COUNT(review_rating) AS rated_orders,
    ROUND(AVG(review_rating), 2) AS avg_rating
FROM vw_clean_shopping_behavior
GROUP BY payment_method
ORDER BY avg_rating ASC;

-- D3. Lowest-rated items (with at least 10 rated orders so one-off ratings don't skew)
SELECT
    category,
    item_purchased,
    COUNT(review_rating) AS rated_orders,
    ROUND(AVG(review_rating), 2) AS avg_rating,
    ROUND(AVG(purchase_amount_usd), 2) AS avg_order_value_usd
FROM vw_clean_shopping_behavior
GROUP BY category, item_purchased
HAVING COUNT(review_rating) >= 10
ORDER BY avg_rating ASC, rated_orders DESC
LIMIT 10;

