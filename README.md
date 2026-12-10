# Financial Performance and Stock Market Analysis Using PostgreSQL

## 1. Project Overview

This project analyses the financial performance and stock market behaviour of Indian listed companies using PostgreSQL.

It combines financial statement data, financial ratios, cash flow information, valuation metrics and stock market data to identify trends, evaluate financial strength and understand the relationship between company fundamentals and market performance.

The project uses SQL joins, filtering, comparisons and sorting across 11 financial datasets to answer 25 business and financial questions.

## 2. Project Objectives

- Analyse company revenue growth and profitability.
- Evaluate debt levels and financial strength.
- Identify potential liquidity and cash flow concerns.
- Examine company valuation using financial ratios.
- Compare stock market performance with company financial performance.
- Identify companies showing improving or weakening financial indicators.
- Apply SQL concepts to real-world financial datasets.

## 3. Dataset Overview

The project uses 11 datasets containing financial and stock market information.

| No. | Table Name | Data Description |
|---|---|---|
| 1 | `annual_p_l1` | Annual profit and loss information |
| 2 | `annual_p_l2` | Additional annual financial metrics and growth data |
| 3 | `balance_sheet_final` | Assets, liabilities, debt and equity |
| 4 | `cash_flow_statments_final` | Cash flow and free cash flow information |
| 5 | `other_metrics_final` | Additional company financial and operational metrics |
| 6 | `price_final` | Stock prices, returns and trading indicators |
| 7 | `ratios1` | Financial ratios and company performance indicators |
| 8 | `ratios2` | Historical financial ratios and averages |
| 9 | `quarterp_l1` | Quarterly profit and loss information |
| 10 | `quarterp_l2` | Additional quarterly profit and loss information |
| 11 | `t1prices` | Previous trading-day price information |

**Note:** These descriptions are based on the dataset names and fields used in the SQL analysis. Exact column definitions, reporting periods and units should be verified against the original data source.

## 4. Data Period and Coverage

The dataset covers approximately **4,668 Indian listed companies** with BSE and NSE identifiers.

The financial data is primarily anchored to **March 2024 (FY2023–24)**, with the latest annual and quarterly reporting periods generally corresponding to March 2024 (Q4 FY24).

The dataset also contains historical financial information and market-performance metrics covering periods of up to **10 years**, depending on the individual metric and company.

### Coverage by Dataset Category

| Dataset Category | Data Coverage |
|---|---|
| Annual Profit and Loss | Latest annual results, preceding years, trailing 12-month figures and historical growth metrics covering up to 10 years. |
| Quarterly Profit and Loss | Latest quarterly results, previous quarters, corresponding prior-year quarters and historical growth metrics. |
| Balance Sheet | Latest reported figures and historical comparisons extending up to 10 years for selected metrics. |
| Cash Flow | Latest available cash flow information and historical comparisons. |
| Financial Ratios | Current financial ratios, preceding-year comparisons and historical averages. |
| Other Metrics | Company-level financial, valuation and trading indicators. |
| Stock Prices and Technical Indicators | Stock price snapshots, moving averages, trading volumes, technical indicators and historical returns. |

### Important Date Considerations

- The majority of companies have a latest annual reporting date of March 2024 (`202403`).
- The majority of companies have a latest quarterly reporting date of March 2024 (`202403`).
- Some companies have earlier reporting dates because of differences in reporting periods or available records.
- Historical metrics include comparisons over 3, 5, 7 and 10 years, depending on the field.
- Exact snapshot dates for current stock prices and technical indicators are not available in the dataset.

**Note:** March 2024 represents the primary financial reporting reference period, not necessarily the exact extraction date of every dataset or stock-market snapshot.

## 5. SQL Concepts Used

The project uses the following SQL concepts:

- `SELECT` – Retrieves relevant company and financial information.
- `FROM` – Specifies the source table.
- `JOIN` – Combines multiple financial datasets.
- `ON` – Specifies the matching condition used to connect datasets.
- `WHERE` – Filters companies based on financial and market conditions.
- `AND` – Applies multiple filtering conditions.
- `IS NOT NULL` – Excludes records with missing values.
- Comparison operators (`>`, `<`, `>=`) – Compares financial metrics against screening thresholds.
- `ORDER BY` – Sorts query results.
- `DESC` – Displays results in descending order.
- Table aliases – Simplifies queries using short table names.

## 6. Financial and Stock Market Analysis

The project contains 25 analytical SQL queries divided into five categories.

### 1. Growth and Profitability

1. Companies with ROCE higher than their five-year average.
2. Companies with sales growth higher than their five-year average.
3. Companies with profit growth higher than their five-year average.
4. Companies with OPM higher than their five-year average.
5. Companies with higher net profit than the same quarter in the previous year.

### 2. Debt and Financial Strength

6. Companies with increasing debt and low interest coverage (below 3).
7. Companies with debt-to-equity above 1 and low interest coverage (below 2).
8. Companies where interest expense exceeds operating cash flow.
9. Companies with increasing debt and declining operating profit.
10. Companies with secured loans greater than unsecured loans.

### 3. Cash Flow and Liquidity

11. Companies with positive net profit but lower operating cash flow.
12. Companies with negative free cash flow and increasing debt.
13. Companies with current ratio below 1 and negative operating cash flow.
14. Companies with increasing net profit but declining operating cash flow.
15. Companies with current assets greater than current liabilities but cash below current liabilities.

### 4. Company Valuation

16. Companies with P/E below their historical five-year P/E and ROE above 15%.
17. Companies with P/E below 15 and three-year profit growth above 20%.
18. Companies with PEG ratio below 1 and profit growth above 15%.
19. Companies with EV/EBITDA above 20 and EBITDA growth below 5%.
20. Companies with price-to-free-cash-flow below 15 and ROCE above 15%.

### 5. Stock Market and Company Performance

21. Companies with positive one-year stock returns but negative profit growth.
22. Companies with negative three-year stock returns despite positive sales growth above 10%.
23. Companies with stock price above the 200-day moving average and Piotroski score of at least 7.
24. Companies with current price above previous-day price and trading volume above the monthly average.
25. Companies with one-year stock returns greater than three-year stock returns.

## 7. Database Relationships

All 11 datasets are connected using the common column `join_key`.

SQL `JOIN` operations are used to combine financial statement data, balance sheet information, cash flow data, financial ratios and stock market information.

This allows financial and market-related information to be analysed together.

## 8. How to Run the Project

1. Download the Financial Sheets dataset from Kaggle.
2. Import the 11 datasets into PostgreSQL.
3. Verify the table names, column names and data types.
4. Check that the common `join_key` is available for joining the datasets.
5. Open the SQL script in DBeaver.
6. Execute the queries individually.
7. Review the results to identify financial and stock-market trends.

## 9. Project Structure

```text
financial-performance-stock-market-analysis/
│
├── docs/
│   └── data_dictionary.md
│
├── sql/
│   └── financial_analysis_queries.sql
│
└── README.md
```

## 10. Key Assumptions and Considerations

- The common `join_key` is used to connect the datasets.
- A market capitalisation filter above 500 represents companies with market capitalisation greater than ₹500 crore, where that filter is applied.
- Screening thresholds are analytical criteria used for this project and are not universal financial standards.
- Financial metrics should be interpreted with their reporting periods and units in mind.
- Banks are included in the dataset. Their debt, interest coverage and cash flow indicators should be interpreted carefully because banking businesses operate differently from non-financial companies.
- The reliability of cross-table comparisons depends on the accuracy and uniqueness of the `join_key` values.
- Historical financial performance does not guarantee future performance.

## 11. Tools and Technologies

- **PostgreSQL:** Database management and SQL-based financial analysis.
- **DBeaver:** SQL query execution and database management.
- **GitHub:** Project documentation, SQL scripts and version control.
- **Kaggle:** Source of the financial datasets.

## 12. Project Limitations

- The analysis depends on the accuracy and completeness of the source datasets.
- Missing values and differences in reporting periods may affect comparisons.
- The screening criteria identify companies for further investigation; they do not provide definitive investment recommendations.
- The analysis is based on historical financial and stock-market data and does not predict future returns.
- Stock-price snapshot dates are not explicitly available for all market-related fields.
- Financial ratios and screening criteria may not be equally suitable for every industry.
- The queries have not been presented as a complete credit-rating model or investment valuation model.

## 13. Disclaimer

This project is created for educational purposes to demonstrate SQL skills and financial data analysis. The screening results are not investment recommendations or financial advice.

## 14. Data Source and Attribution

**Dataset:** [Financial Sheets – Kaggle](https://www.kaggle.com/datasets/pacificrm/financial-sheets)

All financial and stock-market data used in this project are sourced from the above Kaggle dataset. Credit for the original dataset belongs to its creator.
