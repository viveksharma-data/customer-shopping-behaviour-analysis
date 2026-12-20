# Customer Shopping Behavior & Revenue Optimization

An end-to-end data analytics project exploring retail purchase behavior, category revenue, discounts, subscriptions, customer loyalty, and review ratings. The project uses **SQL (MySQL)** for data auditing, cleaning, segmentation, and business analysis, and **Power BI** for an interactive dashboard.

## Dashboard Preview

![Retail Customer Behavior Dashboard](images/dashboard-preview.webp)

## Project objective

Retail stakeholders need a clearer view of which product categories, customer segments, seasons, and promotional tactics are associated with purchase value and customer satisfaction. This analysis organizes the available purchase data into a reproducible SQL workflow and an interactive Power BI report.

## Dataset overview

- **Rows:** 3,900 purchase records
- **Columns:** 18
- **Unique Customer IDs:** 3,900
- **Total purchase value:** $233,081
- **Average purchase amount:** $59.76
- **Missing review ratings:** 37

The dataset includes age, gender, item, category, purchase amount, location, season, review rating, subscription status, shipping type, discount and promo-code flags, previous purchases, payment method, and purchase frequency.

> **Data-use note:** Before making this repository public, confirm that the dataset's original source permits redistribution. If redistribution is not permitted or the license is unclear, remove `data/customer_shopping_behavior.csv` from the public repository and add instructions for obtaining it from the original source. Keep customer-level data out of public repositories if it is private or identifying.

## Tools and technologies

- **MySQL 8.0+** — table creation, data-quality checks, cleaning view, segmentation, and analytical queries
- **Microsoft Power BI Desktop** — interactive dashboard and KPI visualizations
- **CSV** — source dataset
- **Git / GitHub** — version control and project documentation

## Repository structure

```text
customer-shopping-behavior-analysis/
├── data/
│   └── customer_shopping_behavior.csv
├── docs/
│   └── business-problem-and-project-charter.pdf
├── images/
│   └── dashboard-preview.webp
├── powerbi/
│   └── customer_shopping_behavior.pbix
├── sql/
│   ├── 01_create_database_and_table.sql
│   ├── 02_data_quality_checks.sql
│   ├── 03_data_cleaning_and_segmentation.sql
│   └── 04_business_analysis.sql
├── .gitignore
└── README.md
```

## Workflow

1. **Create and load the raw table** — create the `retail_behavior_project` database and `raw_customer_shopping_behavior` table, then import the CSV using MySQL Workbench.
2. **Audit data quality** — check row counts, unique IDs, revenue totals, missing values, duplicate IDs, and categorical consistency.
3. **Clean and prepare data** — create `vw_clean_shopping_behavior`, standardize column names and text values, convert review ratings, retain a missing-rating flag, and derive age and loyalty groups.
4. **Analyze business questions** — query category and item revenue, seasonal performance, location performance, discount patterns, subscriptions, loyalty, and customer ratings.
5. **Explore the Power BI dashboard** — use the slicers to explore category, season, gender, loyalty tier, discount, and subscription status.

Run the SQL files in numeric order. The scripts use MySQL syntax and the cleaning script uses a common table expression and `ROW_NUMBER()`, so use MySQL 8.0 or later.

## Dashboard overview

The supplied dashboard presents these headline measures:

| KPI | Displayed value |
|---|---:|
| Total purchase value | $233.08K |
| Purchase records | 3,900 |
| Average purchase amount (AOV) | $59.76 |
| Average review rating | 3.75 |
| Discount rate | 43.00% |
| Subscription rate | 27.00% |

It also includes:

- Revenue by product category
- Revenue by season, split by subscription status
- Average review rating by shipping type
- A summary table of items, categories, purchase-record counts, revenue, and average ratings
- Slicers for category, season, gender, loyalty tier, discount, and subscription status

## Business questions explored

1. Which categories and items contribute most to revenue?
2. How do seasonal and geographic patterns relate to purchase volume and value?
3. How do discounted and non-discounted records compare in average purchase amount and purchase history?
4. Do `Discount Applied` and `Promo Code Used` match row for row?
5. How do subscription status and loyalty segments relate to spending and purchase frequency?
6. Which categories, shipping types, payment methods, and items have lower average review ratings?
7. How should missing review ratings be represented in reporting?

## Initial observations

- Clothing is the largest revenue category in the dashboard, followed by Accessories, Footwear, and Outerwear.
- Discounted records account for **43%** of the dataset. The project charter reports a $59.28 average purchase amount for discounted records versus $60.13 for non-discounted records. This is a descriptive comparison, not proof that discounts cause lower spending.
- Subscription status is **Yes** for 27% of records. The supplied data has no female records marked as subscribed, while 39.71% of male records are marked subscribed. Treat this as a data/segment anomaly to investigate, not as a general customer behavior conclusion.
- The 37 missing review ratings are retained as missing and tracked with a flag rather than silently replaced with an assumed score.
- `Discount Applied` and `Promo Code Used` each have 1,677 Yes and 2,223 No records. The SQL includes a row-level mismatch check; equal totals alone do not prove row-level equality.

## Important interpretation notes

- The source contains one row per Customer ID (3,900 unique IDs) and no separate order identifier. Interpret counts as purchase records unless the dataset documentation establishes that each record is an order.
- The analysis is based only on the supplied dataset. It does not establish causation or explain why a segment pattern exists.
- The SQL cleaning view uses `ROW_NUMBER()` partitioned by Customer ID. In this dataset Customer IDs are unique, so the deduplication step does not remove rows. If duplicates are introduced in another version, define a reliable tie-breaker before selecting a row.

## How to open the Power BI report

1. Install or open Power BI Desktop.
2. Open `powerbi/customer_shopping_behavior.pbix`.
3. If Power BI asks for a data-source location, point it to `data/customer_shopping_behavior.csv` and apply the changes.
4. Review the slicers and visuals to explore the report.

## Project files

- [Business problem and project charter](docs/business-problem-and-project-charter.pdf)
- [Power BI report](powerbi/customer_shopping_behavior.pbix)
- [SQL workflow](sql/)
- [Dashboard preview](images/dashboard-preview.webp)

## Author

**Vivek Sharma**  
Data Analytics Portfolio Project  

Add your LinkedIn and GitHub profile links here after publishing the repository.
