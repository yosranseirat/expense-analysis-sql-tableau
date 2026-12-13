# January vs. February 2026 Expense Analysis

**Tools:** SQL (SQLite) · Excel (PivotTables) · Tableau Public

**Question:** Which departments and expense categories drove the change in spending from January to February 2026?

👉 **[View the interactive Tableau dashboard](PASTE_TABLEAU_PUBLIC_LINK_HERE)**

![Dashboard](images/dashboard.png)

---

## Key findings

| Department | Category | January | February | $ Change | % Change |
|---|---|---:|---:|---:|---:|
| IT | Software | $10,000 | $12,000 | **+$2,000** | +20.0% |
| Operations | Shipping | $6,000 | $4,800 | **–$1,200** | –20.0% |
| IT | Training | $200 | $500 | +$300 | **+150.0%** |
| Operations | Supplies | $900 | $1,050 | +$150 | +16.7% |
| **Total** | | **$17,100** | **$18,350** | **+$1,250** | **+7.3%** |

- **Software moved the most money.** At +$2,000 it was larger than the entire net change of +$1,250, because the drop in Shipping offset part of it.
- **Training had the biggest percent jump** (+150%), but only +$300, because it started from a small base.
- **Shipping was the only category that went down** (–$1,200).

**Why I looked at both:** dollar change shows where the money went; percent change shows where spending changed fastest. Sorting by percent alone would have put Training first, even though Software had almost 7× the dollar impact.

---

## Process

1. **SQL:** loaded the raw expense data, summarized spending by month, department, and category, and calculated dollar and percent change ([sql/expense_analysis.sql](sql/expense_analysis.sql)).
2. **Excel:** rebuilt the monthly totals with PivotTables to check that the SQL results matched the source data ([excel/](excel/)).
3. **Tableau:** built a dashboard with dollar and percent change charts and a department filter.

---

## How to run it

You only need **SQLite**. It comes preinstalled on macOS. On Windows, download the "sqlite-tools" bundle from [sqlite.org/download.html](https://www.sqlite.org/download.html).

```bash
# 1. Download this repo (Code → Download ZIP) and unzip it, or clone it:
git clone https://github.com/yosranseirat/expense-analysis-sql-tableau.git

# 2. Move into the project folder
cd expense-analysis-sql-tableau

# 3. Run the full analysis
sqlite3 < sql/expense_analysis.sql
```

The script loads the CSV into a temporary database, runs every query, and saves the results to `output/expense_changes.csv` (the file the Tableau dashboard uses).

### Expected output

```
total_expenses
--------------
10

month    total_spend
-------  -----------
2026-01  17100.0
2026-02  18350.0

department  category  january  february  dollar_change  percent_change
----------  --------  -------  --------  -------------  --------------
IT          Software  10000.0  12000.0   2000.0         20.0
Operations  Shipping  6000.0   4800.0    -1200.0        -20.0
IT          Training  200.0    500.0     300.0          150.0
Operations  Supplies  900.0    1050.0    150.0          16.67
```

If your output matches this, you've reproduced the analysis.

---

## Validation

I checked the SQL totals against Excel PivotTables built from the same raw data. The monthly totals and category changes matched.

![Excel check](images/excel_check.png)

---

## Repository contents

```
├── data/expenses-practice.csv     raw expense records (practice dataset, 10 rows)
├── sql/expense_analysis.sql       full analysis script
├── output/expense_changes.csv     query results used in Tableau
├── excel/                         PivotTable validation workbook
└── images/                        dashboard and validation screenshots
```

**Data note:** this project uses a practice dataset built to mirror a real month-over-month expense review. It contains no company data.
