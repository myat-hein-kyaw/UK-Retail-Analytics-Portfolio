# UK Retail — Power BI Business Performance Dashboard

**Author:** Myat Hein Kyaw  
**Project type:** Personal technical portfolio | December 2026  
**Tool:** Microsoft Power BI Desktop

## Overview

An interactive business intelligence dashboard developed using synthetic UK retail data covering September–November 2026.

The dashboard presents business performance, financial KPIs and data quality results as part of an end-to-end analytics workflow using Excel, MySQL and Power BI.

## Dashboard pages

### Page 1 — Executive Overview

- Total revenue, gross profit, gross profit margin and transaction count.
- Revenue and gross profit by product category.
- Revenue distribution by sales channel.
- Monthly revenue trends.
- Interactive product category filtering.

### Page 2 — Data Quality & Validation

- Original and cleaned record counts.
- Duplicate records removed.
- Missing customer identifiers.
- Unmatched product references.
- Financially reportable transactions.
- Financial reporting coverage.
- Cross-platform KPI validation.

## Technical implementation

- Power Query for data preparation and transformation.
- Relational data modelling to connect business datasets.
- DAX measures for financial KPIs and reporting metrics.
- Interactive charts, KPI cards and category filtering.
- Cross-platform reconciliation against Excel and MySQL.

## Validated KPI results

| KPI | Result |
|---|---:|
| Reported revenue | £24,377.40 |
| Reported cost | £12,440.10 |
| Gross profit | £11,937.30 |
| Gross profit margin | 48.97% |
| Total transactions | 500 |
| Net recorded units | 2,325 |
| Financially reportable transactions | 499 |
| Financial reporting coverage | 99.80% |

All eight KPI results were reconciled across Excel, MySQL and Power BI.

## Data quality and reporting limitations

- The dataset is synthetic and does not represent actual company financial performance.
- Three duplicate records were removed from the original 503 sales records.
- Three missing customer identifiers were assigned UNKNOWN.
- One unmatched product reference was excluded from financial calculations but retained in transaction and recorded-unit counts.
- One negative quantity record was retained and flagged for investigation without assuming a confirmed return.
- Financial reporting coverage measures transaction eligibility, not overall data accuracy.
- Gross profit excludes operating expenses and should not be interpreted as net profit.

## How to view the dashboard

### PDF version

Open the PDF to review both dashboard pages without installing Power BI.

- [View Dashboard PDF](Retail_Business_Dashboard.pdf)

### Interactive Power BI version

Download the PBIX file and open it using Microsoft Power BI Desktop.

- [Power BI Project File](Retail_Business_Dashboard.pbix)

Refreshing the underlying data may require updating the original data source paths.

## Supporting documentation

- [Main Project Overview](../README.md)
- [Data Quality & Validation Log](../DATA_QUALITY_LOG.md)
- [Excel Business Analysis](../01_Excel_Business_Analysis/)
- [SQL Data Quality and Business Reporting](../02_SQL_Data_Quality/)

## Technical skills demonstrated

Microsoft Power BI, Power Query, DAX, Data Modelling, Business Intelligence, Data Visualisation, KPI Reporting, Data Quality and Business Analysis.
