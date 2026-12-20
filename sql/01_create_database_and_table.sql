-- 1. Create database and select it

CREATE DATABASE IF NOT EXISTS retail_behavior_project;

USE retail_behavior_project;

-- 2. Create table for raw CSV data

CREATE TABLE IF NOT EXISTS raw_customer_shopping_behavior (
    `Customer ID` INT,
    `Age` INT,
    `Gender` VARCHAR(20),
    `Item Purchased` VARCHAR(50),
    `Category` VARCHAR(50),
    `Purchase Amount (USD)` DECIMAL(10, 2),
    `Location` VARCHAR(50),
    `Size` VARCHAR(10),
    `Color` VARCHAR(30),
    `Season` VARCHAR(20),
    `Review Rating` VARCHAR(10) NULL,
    `Subscription Status` VARCHAR(10),
    `Shipping Type` VARCHAR(30),
    `Discount Applied` VARCHAR(10),
    `Promo Code Used` VARCHAR(10),
    `Previous Purchases` INT,
    `Payment Method` VARCHAR(30),
    `Frequency of Purchases` VARCHAR(30)
);

-- 3. Import customer_shopping_behavior.csv:
-- In MySQL Workbench: right-click raw_customer_shopping_behavior -> Table Data Import Wizard -> select customer_shopping_behavior.csv -> Next through completion.

-- 4. Check row count (expected: 3900)

SELECT COUNT(*) AS total_rows
FROM raw_customer_shopping_behavior;


