# Data Quality & Validation Log

## 1. Overview

This document provides a standalone data quality summary for the UK Retail Analytics Portfolio, enabling stakeholders to understand data reliability and reporting limitations without reviewing the underlying SQL scripts or technical implementation.

- Dataset: Synthetic UK retail sales data
- Reporting period: September–November 2026
- Tools: Microsoft Excel, MySQL and Power BI

## 2. Data Quality Summary

| Validation Metric | Result |
|---|---:|
| Original records | 503 |
| Duplicate records removed | 3 |
| Clean transactions retained | 500 |
| Missing customer IDs | 3 |
| Unmatched product references | 1 |
| Negative quantity records | 1 |
| Financially reportable transactions | 499 |
| Financial reporting coverage | 99.80% |

## 3. Data Quality Issue Log

| Issue | Records | Resolution | Status |
|---|---:|---|---|
| Duplicate records | 3 | Removed from the cleaned dataset | Resolved |
| Missing customer IDs | 3 | Assigned UNKNOWN to retain transactions | Handled |
| Unmatched product ID (P999) | 1 | Retained in transaction counts but excluded from financial KPIs | Controlled exception |
| Negative quantity (-2) | 1 | Retained and flagged for investigation without assuming a return | Flagged |

## 4. Record Reconciliation

- Raw records: 503
- Less duplicate records: 3
- Clean transactions: 500
- Less financially unreportable transactions: 1
- Financially reportable transactions: 499

Financial reporting coverage:

499 / 500 × 100 = 99.80%

## 5. Cross-Platform KPI Validation

The following eight KPIs were reconciled across Excel, MySQL and Power BI.

| KPI | Validated Result |
|---|---:|
| Reported revenue | £24,377.40 |
| Reported cost | £12,440.10 |
| Gross profit | £11,937.30 |
| Gross profit margin | 48.97% |
| Total transactions | 500 |
| Net recorded units | 2,325 |
| Financially reportable transactions | 499 |
| Financial reporting coverage | 99.80% |

## 6. Reporting Limitations

- The dataset is synthetic and intended for portfolio demonstration.
- Financial KPIs exclude transactions with unmatched product references.
- Missing customer IDs limit customer-level analysis.
- Negative quantities require further business validation.
- Financial reporting coverage measures transaction eligibility, not overall data accuracy.

## 7. Supporting Documentation

- [Excel Business Analysis](01_Excel_Business_Analysis/)
- [SQL Data Quality and Analysis](02_SQL_Data_Quality/)
- [Power BI Dashboard](03_PowerBI_Dashboard/)

The Power BI dashboard also includes a dedicated Data Quality & Validation page.

## 8. Continuous Improvement

This standalone log was added following professional feedback received on LinkedIn to improve stakeholder accessibility, reporting transparency and documentation quality.

**Document updated:** 13 December 2026

**Author:** Myat Hein Kyaw
