# UK Retail — SQL Data Quality & Business Reporting

## Overview
A portfolio project using MySQL 8.0 and a synthetic UK retail dataset covering September–November 2026. The objective is to preserve raw data, identify quality issues, build a cleaned dataset and reconcile business reporting against an Excel analysis.

## Reproduce the analysis
Use MySQL Server 8.0 and MySQL Workbench. Run the following scripts in order on a fresh database with no existing project tables. Execute each script once; the import and cleaning scripts are not designed for repeated execution against populated tables. The import script may have a `(1)` suffix if downloaded more than once.

| Script | Purpose |
|---|---|
| `01_database_setup.sql` | Create database and four source tables |
| `02_import_retail_data.sql` | Import 607 rows across four tables |
| `03_data_quality_analysis.sql` | Identify duplicate IDs, missing customers, unmatched products, negative quantities and channel variations |
| `04_data_cleaning.sql` | Build a separate cleaned sales table using ROW_NUMBER, COALESCE, NULLIF and CASE |
| `05_data_validation.sql` | Validate cleaned records and remaining exceptions |
| `06_business_reporting.sql` | Calculate KPIs, category and channel performance and inventory shortfalls |
| `07_advanced_analysis.sql` | Rank products with a CTE and DENSE_RANK window functions |

## Data quality and reporting policy
- 503 raw sales records reduced to 500 unique sales IDs; three exact duplicate rows removed, keeping the first occurrence.
- Three missing customer IDs replaced with UNKNOWN in the cleaned table; these are transactions with unknown customers, not three distinct customers.
- Channel labels standardised to Online and Store.
- Unmatched product P999 (S0181) retained in transaction and recorded-unit counts but excluded from financial calculations because its price and cost are unavailable.
- Negative quantity -2 (S0245) retained in signed financial and unit totals and identified by validation queries. Its cause is unconfirmed; it is not assumed to be a return.
- Raw data remains unchanged. The cleaned table does not enforce foreign keys because unresolved references are deliberately retained.

## Results
| KPI | Value |
|---|---:|
| Transactions | 500 |
| Financially reportable transactions | 499 |
| Net units recorded | 2,325 |
| Reported revenue | £24,377.40 |
| Reported cost | £12,440.10 |
| Gross profit | £11,937.30 |
| Gross profit margin | 48.97% |
| Financial reporting coverage (transaction count) | 99.80% |

All eight KPI values match the companion Excel analysis. Financial reporting coverage measures the proportion of transactions with matched product references in this dataset, not the proportion of revenue captured.

## Business findings
- Electronics led category revenue (£11,337) and gross profit (£5,388).
- Headphones ranked first by revenue (£5,370).
- Store revenue was £12,467.70 across 254 transactions; online revenue was £11,909.70 across 246 transactions.
- USB Cable and Biscuits were below their reorder thresholds by seven and two units respectively. These are threshold shortfalls, not necessarily optimal order quantities.

## Technical skills
Relational database design, SQL DDL/DML, transactional import, data profiling, deduplication, NULL handling, CASE expressions, INNER and LEFT JOIN, GROUP BY, HAVING, CTEs, ROW_NUMBER, DENSE_RANK and cross-platform KPI reconciliation.

## Limitations
This is a synthetic portfolio dataset, not a live commercial system. Reported financial results are conditional on available product prices and costs and include the unresolved negative quantity. Scripts are intended for sequential execution on a fresh schema. The raw channel audit returns binary values which MySQL Workbench may display as BLOB; this is a display behaviour, not a data error.

## Supporting documentation

- [Main Project Overview](../README.md)
- [Data Quality & Validation Log](../DATA_QUALITY_LOG.md)
- [Excel Business Analysis](../01_Excel_Business_Analysis/)
- [Power BI Dashboard (PDF)](../03_PowerBI_Dashboard/Retail_Business_Dashboard.pdf)

The SQL analysis forms part of the end-to-end retail analytics workflow, with eight business KPIs reconciled across Excel, MySQL and Power BI.
