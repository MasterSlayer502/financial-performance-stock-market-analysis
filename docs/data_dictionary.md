# Data Dictionary

## Project: Financial Performance and Stock Market Analysis Using PostgreSQL

## 1. Overview

This project uses 11 datasets containing financial statements, financial ratios, company metrics and stock market information for Indian listed companies.

The datasets are connected using the common column `join_key` to perform financial analysis through PostgreSQL.

The descriptions below are based on the dataset names and the fields used in the project's SQL queries.

## 2. Dataset Description

| No. | Table Name | Description |
|---|---|---|
| 1 | `annual_p_l1` | Contains annual profit and loss statement data. |
| 2 | `annual_p_l2` | Contains additional annual profit and loss statement data. |
| 3 | `balance_sheet_final` | Contains balance sheet information, including assets, liabilities, loans and equity-related data. |
| 4 | `cash_flow_statments_final` | Contains cash flow information, including cash from operations and free cash flow. |
| 5 | `other_metrics_final` | Contains additional company financial and operational metrics used for analysis. |
| 6 | `price_final` | Contains stock price and market-related information. |
| 7 | `ratios1` | Contains financial ratios used to evaluate profitability, returns and financial performance. |
| 8 | `ratios2` | Contains additional financial and valuation ratios. |
| 9 | `quarterp_l1` | Contains quarterly profit and loss information. |
| 10 | `quarterp_l2` | Contains additional quarterly profit and loss information. |
| 11 | `t1prices` | Contains previous trading-day price information used for stock price comparisons. |

## 3. Database Relationships

All 11 datasets are connected using the common column `join_key`.

SQL JOIN operations are used to combine financial statement data, financial ratios, company metrics and stock market information for analysis.
