# UK Retail Analytics | Excel, MySQL & Power BI

**Myat Hein Kyaw — Personal technical portfolio | December 2026**

An end-to-end analytics project using synthetic UK retail data to investigate data quality, reconcile financial KPIs and communicate actionable business insights through an interactive dashboard.

**[View the Power BI dashboard (PDF)](03_PowerBI_Dashboard/Retail_Business_Dashboard.pdf)** · **[Download the Power BI project](03_PowerBI_Dashboard/Retail_Business_Dashboard.pbix)**

**[View the Data Quality & Validation Log](DATA_QUALITY_LOG.md)**

## Business objectives

- Assess sales performance by product category, channel and month.
- Detect, document and resolve data quality issues without altering the raw dataset.
- Reconcile eight KPIs across Excel, MySQL and Power BI.
- Identify inventory replenishment risks.

## Project workflow

| Stage | Tools and techniques | Deliverables |
|---|---|---|
| 1. Excel analysis | XLOOKUP, SUMIFS, COUNTIFS, PivotTables, data validation and inventory flags | [Excel workbook](01_Excel_Business_Analysis/Retail_Business_Analysis.xlsx) · [Documentation](01_Excel_Business_Analysis/README_Final.md) |
| 2. SQL analysis | MySQL 8.0, joins, aggregations, CTEs, ROW_NUMBER, DENSE_RANK, transactional imports | [SQL scripts and documentation](02_SQL_Data_Quality/) |
| 3. Power BI | Power Query, relational modelling, DAX measures, interactive slicers and KPI reconciliation | [Dashboard files](03_PowerBI_Dashboard/) |

## Key results

| KPI | Result |
|---|---:|
| Reported revenue | £24,377.40 |
| Reported cost of goods sold | £12,440.10 |
| Gross profit | £11,937.30 |
| Gross profit margin | 48.97% |
| Cleaned transactions | 500 |
| Net recorded units | 2,325 |
| Financially reportable transactions | 499 |
| Financial reporting coverage | 99.80% |

All eight KPI values were reconciled across the three tools. Coverage is the proportion of transactions with matched product references, not the proportion of revenue captured.

## Data quality and controls

| Finding | Treatment |
|---|---|
| 503 raw sales records | Preserved original data |
| 3 exact duplicate rows | Removed, retaining 500 unique sales IDs |
| 3 missing customer identifiers | Labelled UNKNOWN |
| Inconsistent channel labels | Standardised to Online and Store |
| 1 unmatched product reference (P999) | Retained in transaction and unit counts; excluded from financial calculations |
| 1 negative quantity (-2) | Retained as signed activity and flagged for review; not assumed to be a confirmed return |

## Business insights

- Electronics led reported category revenue (£11,337) and gross profit (£5,388); review demand and stock availability.
- Headphones ranked first by product revenue (£5,370).
- Store revenue (£12,467.70) represented 51.14% of reported revenue, compared with online revenue (£11,909.70).
- November recorded the highest monthly reported revenue in the period.
- USB Cable and Biscuits were below their reorder thresholds by seven and two units respectively. Review replenishment needs; these are not recommended order quantities.

## Reproduce the project

1. Download the [synthetic source workbook](01_Excel_Business_Analysis/UK_Retail_Raw_Dataset.xlsx) and open the Excel analysis workbook.
2. In MySQL Workbench with MySQL Server 8.0, execute the seven numbered SQL scripts in order on a fresh project schema. Run the import and cleaning scripts only once.
3. Open the PBIX in Power BI Desktop. To refresh on another computer, use Home > Transform data > Data source settings > Change Source and select the downloaded source workbook, then refresh.

## Scope and limitations

The dataset contains simulated UK retail sales for September–November 2026, with 12 products, 80 customer master records and inventory data. This is a personal portfolio project, not real company data or professional employment. One unmatched transaction is excluded from financial totals, and the unresolved negative quantity remains included as signed activity. Gross profit excludes operating expenses and is not net profit.

## Skills demonstrated

Data cleaning · Data quality validation · Excel reporting · SQL querying · Relational modelling · Power Query · DAX · Business intelligence · KPI reconciliation · Business communication
