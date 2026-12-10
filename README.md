# Financial Performance and Stock Market Analysis Using PostgreSQL

## Project Overview

This project analyses the financial performance and stock market behaviour of Indian listed companies using PostgreSQL.

It combines financial statement data, financial ratios, cash flow information, valuation metrics and stock market data to identify trends, evaluate financial strength and understand the relationship between company fundamentals and market performance.

The project uses SQL joins, filtering and analytical comparisons across 11 financial datasets to answer 25 business and financial questions.

## Project Objectives

- Analyse company revenue growth and profitability.
- Evaluate debt levels and financial strength.
- Identify potential liquidity and cash flow concerns.
- Examine company valuation using financial ratios.
- Compare stock market performance with company financial performance.
- Identify companies showing improving or weakening financial indicators.

## Dataset Overview

The project uses 11 datasets containing financial and stock market information.

| No. | Table Name | Data Description |
|---|---|---|
| 1 | `annual_p_l1` | Annual profit and loss information |
| 2 | `annual_p_l2` | Additional annual financial metrics and growth data |
| 3 | `balance_sheet_final` | Assets, liabilities, debt and equity |
| 4 | `cash_flow_statments_final` | Cash flow and free cash flow information |
| 5 | `other_metrics_final` | Additional financial and valuation metrics |
| 6 | `price_final` | Stock prices, returns and trading indicators |
| 7 | `ratios1` | Financial ratios and company performance indicators |
| 8 | `ratios2` | Historical financial ratios and averages |
| 9 | `quarterp_l1` | Quarterly profit and loss information |
| 10 | `quarterp_l2` | Additional quarterly profit and loss information |
| 11 | `t1prices` | Previous trading day's price information |

**Note:** These descriptions are based on the fields used in the SQL analysis. Exact column definitions, reporting periods and units should be verified against the original data source.

## SQL Concepts Used

- `SELECT`
- `FROM`
- `WHERE`
- `AND`
- `INNER JOIN`
- `ORDER BY`
- `IS NOT NULL`
- Comparison operators (`>`, `<`, `=`)
- Table aliases
- Filtering and sorting
- Joining multiple datasets

## Analysis Categories

The project contains 25 analytical SQL queries divided into five categories.

### 1. Growth and Profitability

1. Companies with ROCE higher than their five-year average.
2. Companies with sales growth higher than their five-year average.
3. Companies with profit growth higher than their five-year average.
4. Companies with OPM higher than their five-year average.
5. Companies with higher net profit than the same quarter in the previous year.

### 2. Debt and Financial Strength

6. Companies with increasing debt and low interest coverage.
7. Companies with debt-to-equity above 1 and low interest coverage.
8. Companies whose interest expense exceeds operating cash flow.
9. Companies with increasing debt and declining operating profit.
10. Companies with higher secured loans than unsecured loans.

### 3. Cash Flow and Liquidity

11. Companies reporting positive net profit but lower operating cash flow.
12. Companies with negative free cash flow and increasing debt.
13. Companies with a current ratio below 1 and negative operating cash flow.
14. Companies with increasing net profit but declining operating cash flow.
15. Companies with current assets exceeding current liabilities but cash below current liabilities.

### 4. Company Valuation

16. Companies trading below their historical five-year P/E with ROE above 15.
17. Companies with P/E below 15 and three-year profit growth above 20.
18. Companies with PEG below 1 and positive profit growth.
19. Companies with EV/EBITDA above 20 and low EBITDA growth.
20. Companies with price-to-free-cash-flow below 15 and ROCE above 15.

### 5. Stock Market and Company Performance

21. Companies with positive one-year stock returns but negative profit growth.
22. Companies with negative three-year stock returns despite positive sales growth.
23. Companies trading above their 200-day moving average with a Piotroski score of at least 7.
24. Companies with rising share prices and trading volume above the monthly average.
25. Companies with one-year stock returns higher than three-year stock returns.

## Database Relationships

The datasets are connected using the common `join_key` column.

SQL `INNER JOIN` operations combine relevant information from different tables using matching keys. This allows financial statements, ratios, cash flow metrics and stock market information to be analysed together.

## Important Assumptions

- The analysis applies a market capitalisation filter of greater than ₹500 crore, as specified in the original SQL script.
- Table aliases are used to make SQL queries easier to read.
- Missing values are filtered using `IS NOT NULL` where relevant.
- Banks are included in the dataset. Their debt and cash flow indicators should be interpreted differently from those of non-financial companies.
- Growth and valuation thresholds are screening criteria used for this project and are not universal investment rules.
- Financial metrics must be checked for consistent reporting periods and units before drawing conclusions.
- The reliability of cross-table comparisons depends on the accuracy and uniqueness of the `join_key` values.

## How to Run the Project

1. Install PostgreSQL.
2. Open your database using a SQL client such as DBeaver.
3. Import the 11 datasets into PostgreSQL.
4. Verify the table names, column names, data types and reporting periods.
5. Open `financial_analysis_queries.sql`.
6. Execute each query separately.
7. Review the results to identify financial and market trends.

## Project Structure

```text
financial-performance-stock-market-analysis/
│
├── README.md
│
├── sql/
│   └── financial_analysis_queries.sql
│
├── docs/
│   └── data_dictionary.md
│
└── .gitignore
```

## Limitations

- The analysis is based on the available datasets and their reported financial information.
- The results depend on data accuracy, completeness
