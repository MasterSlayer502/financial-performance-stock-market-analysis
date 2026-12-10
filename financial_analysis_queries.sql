
-- READ ME
-- 1. Table aliases such as a, b, r, p and c are short names for tables.
-- 2. All tables are connected using join_key.
-- 3. Market Capitalization > 500 means companies worth more than Rs 500 crore.
-- 4. Banks are included in the data. Be careful when interpreting their
--    debt and cash flow because banking businesses work differently.
-- 5. Run each question separately if you want to check its output.


-- =====================================================================
-- CATEGORY 1: GROWTH AND PROFITABILITY
-- =====================================================================

-- 1.1 Which companies have ROCE higher than their 5-year average?
-- Why:
-- ROCE measures how efficiently a company uses its capital.
-- Comparing it with its 5-year average shows whether
-- its capital efficiency has improved.

SELECT
    a."Name",
    a."Industry",
    a."Return on capital employed",
    r."Average return on capital employed 5Years"
FROM annual_p_l1 a
JOIN ratios2 r ON a.join_key = r.join_key
WHERE a."Name" IS NOT NULL
  AND a."Industry" IS NOT NULL
  AND a."Market Capitalization" IS NOT NULL
  AND a."Return on capital employed" IS NOT NULL
  AND r."Average return on capital employed 5Years" IS NOT NULL
  AND a."Market Capitalization" > 500
  AND a."Return on capital employed" >
      r."Average return on capital employed 5Years"
ORDER BY a."Return on capital employed" DESC;


-- 1.2 Which companies have sales growth higher than their 5-year average?
-- Why:
-- Sales growth shows how quickly revenue is increasing.
-- Comparing it with the 5-year average helps identify
-- companies whose sales growth is improving.

SELECT
    q."Name",
    q."Industry",
    q."Sales growth",
    g."Sales growth 5Years"
FROM quarterp_l1 q
JOIN annual_p_l2 g ON q.join_key = g.join_key
WHERE q."Name" IS NOT NULL
  AND q."Industry" IS NOT NULL
  AND q."Market Capitalization" IS NOT NULL
  AND q."Sales growth" IS NOT NULL
  AND g."Sales growth 5Years" IS NOT NULL
  AND q."Market Capitalization" > 500
  AND q."Sales growth" > g."Sales growth 5Years"
ORDER BY q."Sales growth" DESC;


-- 1.3 Which companies have profit growth higher than their 5-year average?
-- Why:
-- Profit growth shows how quickly company profits are increasing.
-- Comparing it with the 5-year average helps identify
-- companies with improving profit growth.

SELECT
    q."Name",
    q."Industry",
    q."Profit growth",
    g."Profit growth 5Years"
FROM quarterp_l1 q
JOIN annual_p_l2 g ON q.join_key = g.join_key
WHERE q."Name" IS NOT NULL
  AND q."Industry" IS NOT NULL
  AND q."Market Capitalization" IS NOT NULL
  AND q."Profit growth" IS NOT NULL
  AND g."Profit growth 5Years" IS NOT NULL
  AND q."Market Capitalization" > 500
  AND q."Profit growth" > g."Profit growth 5Years"
ORDER BY q."Profit growth" DESC;


-- 1.4 Which companies have operating profit margins higher than their 5-year average?
-- Why:
-- OPM shows how much operating profit a company earns from its sales.
-- A higher current OPM than its 5-year average indicates
-- an improvement in operating profitability.

SELECT
    a."Name",
    a."Industry",
    a."OPM",
    r."OPM 5Year"
FROM annual_p_l1 a
JOIN ratios2 r ON a.join_key = r.join_key
WHERE a."Name" IS NOT NULL
  AND a."Industry" IS NOT NULL
  AND a."Market Capitalization" IS NOT NULL
  AND a."OPM" IS NOT NULL
  AND r."OPM 5Year" IS NOT NULL
  AND a."Market Capitalization" > 500
  AND a."OPM" > r."OPM 5Year"
ORDER BY a."OPM" DESC;


-- 1.5 Which companies earned more profit this quarter than the same quarter last year?
-- Why:
-- Comparing the same quarter across two years avoids
-- some seasonal differences in business performance.

SELECT
    a."Name",
    a."Industry",
    a."Net Profit latest quarter",
    b."Net Profit preceding year quarter"
FROM quarterp_l1 a
JOIN quarterp_l2 b ON a.join_key = b.join_key
WHERE a."Name" IS NOT NULL
  AND a."Industry" IS NOT NULL
  AND a."Market Capitalization" IS NOT NULL
  AND a."Net Profit latest quarter" IS NOT NULL
  AND b."Net Profit preceding year quarter" IS NOT NULL
  AND a."Market Capitalization" > 500
  AND a."Net Profit latest quarter" >
      b."Net Profit preceding year quarter"
ORDER BY a."Net Profit latest quarter" DESC;



-- =====================================================================
-- CATEGORY 2: DEBT AND FINANCIAL STRENGTH
-- =====================================================================

-- 2.1 Which companies increased their debt while having low interest coverage?
-- Why:
-- Debt shows how much the company has borrowed.
-- Interest coverage shows its ability to pay interest.
-- Increasing debt with weak interest coverage can indicate financial risk.

SELECT
    b."Name",
    b."Industry",
    b."Debt",
    b."Debt preceding year",
    o."Interest Coverage"
FROM balance_sheet_final b
JOIN other_metrics_final o ON b.join_key = o.join_key
WHERE b."Name" IS NOT NULL
  AND b."Industry" IS NOT NULL
  AND b."Market Capitalization" IS NOT NULL
  AND b."Debt" IS NOT NULL
  AND b."Debt preceding year" IS NOT NULL
  AND o."Interest Coverage" IS NOT NULL
  AND b."Market Capitalization" > 500
  AND b."Debt" > b."Debt preceding year"
  AND o."Interest Coverage" < 3
ORDER BY b."Debt" DESC;


-- 2.2 Which companies have debt higher than equity and low interest coverage?
-- Why:
-- Debt-to-equity indicates how much a company depends on borrowing.
-- A ratio above 1 means debt is greater than equity.
-- Low interest coverage indicates difficulty in meeting interest costs.

SELECT
    r."Name",
    r."Industry",
    r."Debt to equity",
    o."Interest Coverage"
FROM ratios1 r
JOIN other_metrics_final o ON r.join_key = o.join_key
WHERE r."Name" IS NOT NULL
  AND r."Industry" IS NOT NULL
  AND r."Market Capitalization" IS NOT NULL
  AND r."Debt to equity" IS NOT NULL
  AND o."Interest Coverage" IS NOT NULL
  AND r."Market Capitalization" > 500
  AND r."Debt to equity" > 1
  AND o."Interest Coverage" < 2
ORDER BY r."Debt to equity" DESC;


-- 2.3 Which companies pay more interest than the cash generated from operations?
-- Why:
-- Interest is the cost of borrowing.
-- Operating cash flow shows cash generated by normal business activities.
-- This comparison identifies companies whose interest expense
-- is greater than their operating cash generation.

SELECT
    a."Name",
    a."Industry",
    a."Interest last year",
    c."Cash from operations last year"
FROM annual_p_l1 a
JOIN cash_flow_statments_final c ON a.join_key = c.join_key
WHERE a."Name" IS NOT NULL
  AND a."Industry" IS NOT NULL
  AND a."Market Capitalization" IS NOT NULL
  AND a."Interest last year" IS NOT NULL
  AND c."Cash from operations last year" IS NOT NULL
  AND a."Market Capitalization" > 500
  AND a."Interest last year" >
      c."Cash from operations last year"
ORDER BY a."Interest last year" DESC;


-- 2.4 Which companies increased their debt while operating profit decreased?
-- Why:
-- Increasing debt while operating profit falls can indicate
-- that the company's financial burden is increasing
-- while its core business performance is weakening.

SELECT
    b."Name",
    b."Industry",
    b."Debt",
    b."Debt preceding year",
    a."Operating profit last year",
    a."Operating profit preceding year"
FROM balance_sheet_final b
JOIN annual_p_l1 a ON b.join_key = a.join_key
WHERE b."Name" IS NOT NULL
  AND b."Industry" IS NOT NULL
  AND b."Market Capitalization" IS NOT NULL
  AND b."Debt" IS NOT NULL
  AND b."Debt preceding year" IS NOT NULL
  AND a."Operating profit last year" IS NOT NULL
  AND a."Operating profit preceding year" IS NOT NULL
  AND b."Market Capitalization" > 500
  AND b."Debt" > b."Debt preceding year"
  AND a."Operating profit last year" <
      a."Operating profit preceding year"
ORDER BY b."Debt" DESC;


-- 2.5 Which companies have more secured loans than unsecured loans?
-- Why:
-- Secured loans are backed by assets.
-- Unsecured loans are not backed by specific collateral.
-- This comparison shows the composition of company borrowings.

SELECT
    "Name",
    "Industry",
    "Secured loan",
    "Unsecured loan"
FROM balance_sheet_final
WHERE "Name" IS NOT NULL
  AND "Industry" IS NOT NULL
  AND "Market Capitalization" IS NOT NULL
  AND "Secured loan" IS NOT NULL
  AND "Unsecured loan" IS NOT NULL
  AND "Market Capitalization" > 500
  AND "Secured loan" > "Unsecured loan"
ORDER BY "Secured loan" DESC;



-- =====================================================================
-- CATEGORY 3: CASH FLOW AND LIQUIDITY
-- =====================================================================

-- 3.1 Which companies report positive net profit but lower operating cash flow?
-- Why:
-- Net profit is the accounting profit after expenses and taxes.
-- Operating cash flow shows the actual cash generated by operations.
-- Lower cash generation than reported profit can indicate
-- a difference between accounting earnings and cash generation.

SELECT
    a."Name",
    a."Industry",
    a."Net profit",
    c."Cash from operations last year"
FROM annual_p_l1 a
JOIN cash_flow_statments_final c ON a.join_key = c.join_key
WHERE a."Name" IS NOT NULL
  AND a."Industry" IS NOT NULL
  AND a."Market Capitalization" IS NOT NULL
  AND a."Net profit" IS NOT NULL
  AND c."Cash from operations last year" IS NOT NULL
  AND a."Market Capitalization" > 500
  AND a."Net profit" > 0
  AND c."Cash from operations last year" < a."Net profit"
ORDER BY a."Net profit" DESC;


-- 3.2 Which companies have negative free cash flow while debt is increasing?
-- Why:
-- Free cash flow is the cash remaining after capital expenditure.
-- Negative free cash flow combined with increasing debt
-- may indicate that the company is borrowing while spending more cash.

SELECT
    b."Name",
    b."Industry",
    c."Free cash flow last year",
    b."Debt",
    b."Debt preceding year"
FROM balance_sheet_final b
JOIN cash_flow_statments_final c ON b.join_key = c.join_key
WHERE b."Name" IS NOT NULL
  AND b."Industry" IS NOT NULL
  AND b."Market Capitalization" IS NOT NULL
  AND c."Free cash flow last year" IS NOT NULL
  AND b."Debt" IS NOT NULL
  AND b."Debt preceding year" IS NOT NULL
  AND b."Market Capitalization" > 500
  AND c."Free cash flow last year" < 0
  AND b."Debt" > b."Debt preceding year"
ORDER BY b."Debt" DESC;


-- 3.3 Which companies have a current ratio below 1 and negative operating cash flow?
-- Why:
-- Current ratio below 1 means current liabilities exceed current assets.
-- Negative operating cash flow means the business is using
-- more cash in its operations than it generates.
-- Both together can indicate liquidity pressure.

SELECT
    o."Name",
    o."Industry",
    o."Current ratio",
    c."Cash from operations last year"
FROM other_metrics_final o
JOIN cash_flow_statments_final c ON o.join_key = c.join_key
WHERE o."Name" IS NOT NULL
  AND o."Industry" IS NOT NULL
  AND o."Market Capitalization" IS NOT NULL
  AND o."Current ratio" IS NOT NULL
  AND c."Cash from operations last year" IS NOT NULL
  AND o."Market Capitalization" > 500
  AND o."Current ratio" < 1
  AND c."Cash from operations last year" < 0
ORDER BY o."Current ratio" ASC;


-- 3.4 Which companies increased net profit while operating cash flow decreased?
-- Why:
-- This compares changes in accounting profit and actual cash generation.
-- It helps identify companies where profit growth
-- is not being supported by operating cash flow growth.

SELECT
    a."Name",
    a."Industry",
    a."Net profit",
    a."Net Profit preceding year",
    c."Cash from operations last year",
    c."Cash from operations preceding year"
FROM annual_p_l1 a
JOIN cash_flow_statments_final c ON a.join_key = c.join_key
WHERE a."Name" IS NOT NULL
  AND a."Industry" IS NOT NULL
  AND a."Market Capitalization" IS NOT NULL
  AND a."Net profit" IS NOT NULL
  AND a."Net Profit preceding year" IS NOT NULL
  AND c."Cash from operations last year" IS NOT NULL
  AND c."Cash from operations preceding year" IS NOT NULL
  AND a."Market Capitalization" > 500
  AND a."Net profit" > a."Net Profit preceding year"
  AND c."Cash from operations last year" <
      c."Cash from operations preceding year"
ORDER BY a."Net profit" DESC;


-- 3.5 Which companies have more current assets than current liabilities but less cash than current liabilities?
-- Why:
-- Current assets include cash, inventory and receivables.
-- Current liabilities are short-term obligations.
-- This comparison identifies companies that have sufficient
-- total current assets but may have limited immediate cash.

SELECT
    "Name",
    "Industry",
    "Current assets",
    "Current liabilities",
    "Cash Equivalents"
FROM balance_sheet_final
WHERE "Name" IS NOT NULL
  AND "Industry" IS NOT NULL
  AND "Market Capitalization" IS NOT NULL
  AND "Current assets" IS NOT NULL
  AND "Current liabilities" IS NOT NULL
  AND "Cash Equivalents" IS NOT NULL
  AND "Market Capitalization" > 500
  AND "Current assets" > "Current liabilities"
  AND "Cash Equivalents" < "Current liabilities"
ORDER BY "Current assets" DESC;



-- =====================================================================
-- CATEGORY 4: COMPANY VALUATION
-- =====================================================================

-- 4.1 Which profitable companies have a P/E lower than their 5-year average?
-- Why:
-- P/E compares the share price with company earnings.
-- A lower current P/E than the 5-year average means
-- the company is valued more cheaply than its own historical average.
-- ROE above 15 indicates a relatively strong return on equity.

SELECT
    a."Name",
    a."Industry",
    a."Price to Earning",
    b."Historical PE 5Years",
    a."Return on equity"
FROM ratios1 a
JOIN ratios2 b ON a.join_key = b.join_key
WHERE a."Name" IS NOT NULL
  AND a."Industry" IS NOT NULL
  AND a."Market Capitalization" IS NOT NULL
  AND a."Price to Earning" IS NOT NULL
  AND b."Historical PE 5Years" IS NOT NULL
  AND a."Return on equity" IS NOT NULL
  AND a."Market Capitalization" > 500
  AND a."Price to Earning" > 0
  AND a."Price to Earning" < b."Historical PE 5Years"
  AND a."Return on equity" > 15
ORDER BY a."Return on equity" DESC;


-- 4.2 Which companies have a P/E below 15 and strong 3-year profit growth?
-- Why:
-- P/E below 15 identifies companies with relatively low earnings valuations.
-- Profit growth above 20 indicates strong historical profit growth.
-- This screens for companies with lower P/E and growing profits.

SELECT
    r."Name",
    r."Industry",
    r."Price to Earning",
    g."Profit growth 3Years"
FROM ratios1 r
JOIN annual_p_l2 g ON r.join_key = g.join_key
WHERE r."Name" IS NOT NULL
  AND r."Industry" IS NOT NULL
  AND r."Market Capitalization" IS NOT NULL
  AND r."Price to Earning" IS NOT NULL
  AND g."Profit growth 3Years" IS NOT NULL
  AND r."Market Capitalization" > 500
  AND r."Price to Earning" > 0
  AND r."Price to Earning" < 15
  AND g."Profit growth 3Years" > 20
ORDER BY g."Profit growth 3Years" DESC;


-- 4.3 Which companies have a PEG ratio below 1 and positive profit growth?
-- Why:
-- PEG compares the P/E ratio with earnings growth.
-- A PEG below 1 is often used as a screening indicator
-- for a lower valuation relative to earnings growth.
-- It should not be treated as proof that a share is undervalued.

SELECT
    o."Name",
    o."Industry",
    o."PEG Ratio",
    g."Profit growth 3Years"
FROM other_metrics_final o
JOIN annual_p_l2 g ON o.join_key = g.join_key
WHERE o."Name" IS NOT NULL
  AND o."Industry" IS NOT NULL
  AND o."Market Capitalization" IS NOT NULL
  AND o."PEG Ratio" IS NOT NULL
  AND g."Profit growth 3Years" IS NOT NULL
  AND o."Market Capitalization" > 500
  AND o."PEG Ratio" > 0
  AND o."PEG Ratio" < 1
  AND g."Profit growth 3Years" > 15
ORDER BY g."Profit growth 3Years" DESC;


-- 4.4 Which companies have high EV/EBITDA but low EBITDA growth?
-- Why:
-- EV/EBITDA compares company value with operating earnings.
-- High EV/EBITDA means investors are paying more for each unit
-- of EBITDA. Low EBITDA growth means operating earnings
-- are not increasing quickly.

SELECT
    o."Name",
    o."Industry",
    o."EVEBITDA",
    g."EBIDT growth 3Years"
FROM other_metrics_final o
JOIN annual_p_l2 g ON o.join_key = g.join_key
WHERE o."Name" IS NOT NULL
  AND o."Industry" IS NOT NULL
  AND o."Market Capitalization" IS NOT NULL
  AND o."EVEBITDA" IS NOT NULL
  AND g."EBIDT growth 3Years" IS NOT NULL
  AND o."Market Capitalization" > 500
  AND o."EVEBITDA" > 20
  AND g."EBIDT growth 3Years" < 5
ORDER BY o."EVEBITDA" DESC;


-- 4.5 Which companies have a low price-to-free-cash-flow ratio and high ROCE?
-- Why:
-- Price to Free Cash Flow compares market value with cash generated.
-- ROCE measures how efficiently the company uses its capital.
-- This screens for companies with a lower cash-flow valuation
-- and strong capital efficiency.

SELECT
    o."Name",
    o."Industry",
    o."Price to Free Cash Flow",
    a."Return on capital employed"
FROM other_metrics_final o
JOIN annual_p_l1 a ON o.join_key = a.join_key
WHERE o."Name" IS NOT NULL
  AND o."Industry" IS NOT NULL
  AND o."Market Capitalization" IS NOT NULL
  AND o."Price to Free Cash Flow" IS NOT NULL
  AND a."Return on capital employed" IS NOT NULL
  AND o."Market Capitalization" > 500
  AND o."Price to Free Cash Flow" > 0
  AND o."Price to Free Cash Flow" < 15
  AND a."Return on capital employed" > 15
ORDER BY a."Return on capital employed" DESC;



-- =====================================================================
-- CATEGORY 5: STOCK MARKET AND COMPANY PERFORMANCE
-- =====================================================================

-- 5.1 Which companies have positive stock returns but negative profit growth?
-- Why:
-- Stock returns show how the share price has performed.
-- Profit growth shows how the company's earnings have changed.
-- This identifies shares performing well despite declining profits.

SELECT
    p."Name",
    p."Industry",
    p."Return over 1year",
    q."Profit growth"
FROM price_final p
JOIN quarterp_l1 q ON p.join_key = q.join_key
WHERE p."Name" IS NOT NULL
  AND p."Industry" IS NOT NULL
  AND p."Market Capitalization" IS NOT NULL
  AND p."Return over 1year" IS NOT NULL
  AND q."Profit growth" IS NOT NULL
  AND p."Market Capitalization" > 500
  AND p."Return over 1year" > 0
  AND q."Profit growth" < 0
ORDER BY p."Return over 1year" DESC;


-- 5.2 Which companies have negative 3-year stock returns despite positive sales growth?
-- Why:
-- Sales growth indicates that revenue has increased.
-- Negative stock returns indicate that the share price has fallen.
-- This identifies companies whose business growth
-- has not translated into positive stock performance.

SELECT
    p."Name",
    p."Industry",
    p."Return over 3years",
    g."Sales growth 3Years"
FROM price_final p
JOIN annual_p_l2 g ON p.join_key = g.join_key
WHERE p."Name" IS NOT NULL
  AND p."Industry" IS NOT NULL
  AND p."Market Capitalization" IS NOT NULL
  AND p."Return over 3years" IS NOT NULL
  AND g."Sales growth 3Years" IS NOT NULL
  AND p."Market Capitalization" > 500
  AND p."Return over 3years" < 0
  AND g."Sales growth 3Years" > 10
ORDER BY g."Sales growth 3Years" DESC;


-- 5.3 Which companies have a share price above their 200-day average and a high Piotroski score?
-- Why:
-- The 200-day moving average shows the longer-term price trend.
-- Piotroski score measures financial strength using a score from 0 to 9.
-- A score of 7 or more indicates a relatively strong score.

SELECT
    p."Name",
    p."Industry",
    p."Current Price",
    p."DMA 200",
    r."Piotroski score"
FROM price_final p
JOIN ratios1 r ON p.join_key = r.join_key
WHERE p."Name" IS NOT NULL
  AND p."Industry" IS NOT NULL
  AND p."Market Capitalization" IS NOT NULL
  AND p."Current Price" IS NOT NULL
  AND p."DMA 200" IS NOT NULL
  AND r."Piotroski score" IS NOT NULL
  AND p."Market Capitalization" > 500
  AND p."Current Price" > p."DMA 200"
  AND r."Piotroski score" >= 7
ORDER BY r."Piotroski score" DESC;


-- 5.4 Which companies have a higher share price and trading volume than the previous day and monthly average?
-- Why:
-- Current Price compared with yesterday's price shows daily price movement.
-- Current trading volume compared with the monthly average
-- shows whether trading activity is higher than usual.

SELECT
    p."Name",
    p."Industry",
    p."Current Price",
    t."t_1_price",
    p."Volume",
    p."Volume 1month average"
FROM price_final p
JOIN t1prices t ON p.join_key = t.join_key
WHERE p."Name" IS NOT NULL
  AND p."Industry" IS NOT NULL
  AND p."Market Capitalization" IS NOT NULL
  AND p."Current Price" IS NOT NULL
  AND t."t_1_price" IS NOT NULL
  AND p."Volume" IS NOT NULL
  AND p."Volume 1month average" IS NOT NULL
  AND p."Market Capitalization" > 500
  AND p."Current Price" > t."t_1_price"
  AND p."Volume" > p."Volume 1month average"
ORDER BY p."Return over 1day" DESC;


-- 5.5 Which companies have higher one-year returns than three-year returns?
-- Why:
-- One-year returns show recent performance.
-- Three-year returns show longer-term performance.
-- Comparing both helps identify companies whose recent
-- stock performance is stronger than their longer-term performance.

SELECT
    "Name",
    "Industry",
    "Return over 1year",
    "Return over 3years"
FROM price_final
WHERE "Name" IS NOT NULL
  AND "Industry" IS NOT NULL
  AND "Market Capitalization" IS NOT NULL
  AND "Return over 1year" IS NOT NULL
  AND "Return over 3years" IS NOT NULL
  AND "Market Capitalization" > 500
  AND "Return over 1year" > "Return over 3years"
ORDER BY "Return over 1year" DESC;
