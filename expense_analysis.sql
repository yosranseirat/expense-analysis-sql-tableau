-- ============================================================
-- January vs. February 2026 Expense Analysis
-- Author: Yosra Nseirat
-- Database: SQLite 3
--
-- How to run (from the main project folder):
--     sqlite3 < sql/expense_analysis.sql
--
-- The script loads data/expenses-practice.csv into a temporary
-- in-memory database, so every run starts fresh.
-- ============================================================

.headers on
.mode column

-- ------------------------------------------------------------
-- Step 1: Load the data
-- ------------------------------------------------------------
DROP TABLE IF EXISTS expenses;
.import --csv data/expenses-practice.csv expenses

-- ------------------------------------------------------------
-- Step 2: Check the load (expected: 10 rows)
-- ------------------------------------------------------------
SELECT COUNT(*) AS total_expenses FROM expenses;

-- ------------------------------------------------------------
-- Step 3: Total spend by month (used to cross-check Excel)
-- Expected: January 17100.0, February 18350.0
-- ------------------------------------------------------------
SELECT
    substr(expense_date, 1, 7)  AS month,
    SUM(CAST(amount AS REAL))   AS total_spend
FROM expenses
GROUP BY month
ORDER BY month;

-- ------------------------------------------------------------
-- Step 4: Dollar and percent change by department and category,
-- largest dollar movement first
-- ------------------------------------------------------------
WITH monthly_totals AS (
    SELECT
        department,
        category,
        SUM(CASE WHEN expense_date LIKE '2026-01-%'
                 THEN CAST(amount AS REAL) ELSE 0 END) AS january,
        SUM(CASE WHEN expense_date LIKE '2026-02-%'
                 THEN CAST(amount AS REAL) ELSE 0 END) AS february
    FROM expenses
    GROUP BY department, category
)
SELECT
    department,
    category,
    january,
    february,
    february - january AS dollar_change,
    ROUND(100.0 * (february - january) / NULLIF(january, 0), 2) AS percent_change
FROM monthly_totals
ORDER BY ABS(dollar_change) DESC;

-- ------------------------------------------------------------
-- Step 5: Export the results for Tableau
-- (percent_change saved as a decimal, e.g. 0.2 = 20%)
-- ------------------------------------------------------------
.mode csv
.once output/expense_changes.csv
WITH monthly_totals AS (
    SELECT
        department,
        category,
        SUM(CASE WHEN expense_date LIKE '2026-01-%'
                 THEN CAST(amount AS REAL) ELSE 0 END) AS january,
        SUM(CASE WHEN expense_date LIKE '2026-02-%'
                 THEN CAST(amount AS REAL) ELSE 0 END) AS february
    FROM expenses
    GROUP BY department, category
)
SELECT
    department,
    category,
    january,
    february,
    february - january AS dollar_change,
    ROUND((february - january) / NULLIF(january, 0), 4) AS percent_change
FROM monthly_totals
ORDER BY ABS(dollar_change) DESC;
