# UK Retail Business Performance & Data Quality Analysis

**Author:** Myat Hein Kyaw  
**Project type:** Personal technical portfolio | December 2026  
**Tool:** Microsoft Excel

## Business objective
Analyse simulated UK retail sales, assess data quality, report financial performance by channel and product category, and identify inventory replenishment risks.

## Dataset
Synthetic retail data for September–November 2026, comprising 503 original sales records, 12 products, 80 customer master records and inventory data. This is a simulated business scenario, not professional employment or real company financial data.

## Technical implementation
- Audited record counts, missing identifiers and duplicate transactions using COUNTA, COUNTBLANK, COUNTIF and UNIQUE.
- Verified and removed three exact duplicate records, retaining 500 transactions.
- Labelled three missing customer identifiers as UNKNOWN and standardised sales channel text using TRIM and PROPER.
- Used XLOOKUP to enrich sales data with product names, categories, prices, costs, customer regions and segments.
- Investigated an unmatched product identifier (P999); retained the transaction but excluded it from financial reporting rather than inventing prices or costs.
- Calculated revenue, cost, gross profit and weighted overall gross profit margin.
- Used SUMIFS, COUNTIFS, PivotTables and a clustered column chart to compare business performance.
- Used IF and MAX to identify inventory reorder flags and stock shortfalls.

- Converted sales dates to numeric Excel dates and separated the data-quality audit into a dedicated worksheet.
- Added a formula-driven negative-quantity flag and removed obsolete external workbook links.

## Key results
| KPI | Result |
|---|---:|
| Reported revenue | £24,377.40 |
| Reported cost of goods sold | £12,440.10 |
| Reported gross profit | £11,937.30 |
| Gross profit margin | 48.97% |
| Transactions after deduplication | 500 |
| Financially reportable transactions | 499 |
| Transaction-level financial reporting coverage | 99.80% |
| Net recorded quantity | 2,325 |

## Category performance
| Category | Reported revenue | Reported gross profit |
|---|---:|---:|
| Electronics | £11,337.00 | £5,388.00 |
| Homeware | £9,085.00 | £4,349.50 |
| Grocery | £2,013.40 | £1,034.60 |
| Stationery | £1,942.00 | £1,165.20 |

## Business findings and recommendations
- Electronics generated the highest reported revenue and gross profit. Review stock availability and demand for this category.
- Electronics and Homeware together accounted for approximately 83.77% of reported revenue.
- Stationery achieved a 60% gross profit margin; investigate opportunities to grow sales while maintaining margins.
- Store revenue exceeded online revenue by £558. Compare channel costs and customer demand before making investment decisions.
- Biscuits and USB Cable were below their reorder thresholds by 2 and 7 units respectively. Review replenishment requirements; these shortfalls are not recommended order quantities.
- Investigate the unresolved P999 product reference and improve product master-data validation.

## Reporting limitations
Financial totals exclude one transaction with an unresolved product reference. Total transaction and unit counts include that transaction (5 units). Three transactions have unknown customer identifiers. One transaction (S0245, Chocolate, quantity -2) has an unverified negative quantity. It is flagged for review and retained as signed activity in the financial totals (revenue -£6, cost -£3, gross profit -£3); it is not assumed to be a confirmed return. The analysis does not include operating expenses, so gross profit is not net profit. Findings demonstrate analytical techniques on synthetic data, not actual business outcomes.

## Deliverables

- [Excel Business Analysis Workbook](Retail_Business_Analysis.xlsx)
- [Original Synthetic Retail Dataset](UK_Retail_Raw_Dataset.xlsx)
- [Data Quality & Validation Log](../DATA_QUALITY_LOG.md)

Open the Excel Business Analysis Workbook in Microsoft Excel to review the sales calculations, KPI summary, category PivotTable and chart, and inventory analysis.

The original synthetic dataset is retained separately for reproducibility.
