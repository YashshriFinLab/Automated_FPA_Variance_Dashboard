# Automated FP&A Variance & Profitability Dashboard

## Project Overview
An end-to-end Financial Planning & Analysis (FP&A) reporting pipeline built using **Python, MySQL, Power BI (DAX), and Excel VBA**. The project automates financial data preparation, P&L variance calculations, interactive KPI visualization, and board-ready PDF reporting across four Indian regional offices (Pune, Mumbai, Bengaluru, and Delhi).

## Tech Stack & Workflow
* **Python (`pandas`, `numpy`):** Generated 24 months of multi-regional Actual vs. Budget financial data across Income, COGS, and OPEX accounts.
* **SQL (MySQL):** Created analytical views (`vw_fpa_variance`) to classify favorable vs. unfavorable variances and flag cost overruns exceeding 10% of budget.
* **Power BI & DAX:** Built dynamic measures (`Actual EBITDA`, `EBITDA Margin %`, `EBITDA Variance`, `Line Variance %`) with regional and date slicers.
* **Excel VBA:** Automated variance table formatting, conditional green/red FP&A color-coding, and one-click PDF board pack generation.

## Key Business Insights
* **Overall Profitability:** Achieved **₹208.14M** in actual revenue with **₹11.30M** in EBITDA (**5.43% margin**), outperforming budget EBITDA by **+₹1.02M**.
* **Cost Overrun Exception:** Flagged **Bengaluru Cloud Operations (General & Admin)** as the highest cost-overrun driver with 11 overrun months totaling **₹2,12,465** in excess spend.

## Dashboard Preview
![Dashboard Preview](Dashboard_Preview.png)
