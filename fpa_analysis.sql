create database fpa_project;
use fpa_project;


#Create Favorable/Unfavorable Varience View
CREATE VIEW vw_fpa_variance AS
SELECT 
    Date,
    Region,
    Department,
    Account,
    Category,
    Budget_INR,
    Actual_INR,
    (Actual_INR - Budget_INR) AS Raw_Variance_INR,
    CASE 
        WHEN Category = 'Income' THEN (Actual_INR - Budget_INR)
        ELSE (Budget_INR - Actual_INR)
    END AS Net_Profit_Impact_INR,
    ROUND(((Actual_INR - Budget_INR) / NULLIF(Budget_INR, 0)) * 100, 2) AS Variance_Pct,
    CASE 
        WHEN Category IN ('COGS', 'OPEX') AND Actual_INR > Budget_INR * 1.10 THEN 'Critical Overrun (>10%)'
        WHEN Category IN ('COGS', 'OPEX') AND Actual_INR > Budget_INR THEN 'Minor Overrun'
        WHEN Category = 'Income' AND Actual_INR < Budget_INR * 0.90 THEN 'Revenue Shortfall (>10%)'
        ELSE 'On Track'
    END AS Status_Flag
FROM fpa_financials;

use fpa_project;
rename table corporate_fpa_data to fpa_financials;

# Monthly P&L Summary (Revenue, COGS, OPEX, EBITDA) by Region
SELECT 
    Date,
    Region,
    round (SUM(CASE WHEN Category = 'Income' THEN Actual_INR ELSE 0 END),2) AS Actual_Revenue,
   round (SUM(CASE WHEN Category = 'COGS' THEN Actual_INR ELSE 0 END),2) AS Actual_COGS,
   round ( SUM(CASE WHEN Category = 'OPEX' THEN Actual_INR ELSE 0 END),2) AS Actual_OPEX,
   round ( SUM(CASE WHEN Category = 'Income' THEN Actual_INR ELSE -Actual_INR END),2) AS Actual_EBITDA,
    ROUND(
        (SUM(CASE WHEN Category = 'Income' THEN Actual_INR ELSE -Actual_INR END) / 
        NULLIF(SUM(CASE WHEN Category = 'Income' THEN Actual_INR ELSE 0 END), 0)) * 100, 2
    ) AS EBITDA_Margin_Pct
FROM fpa_financials
GROUP BY Date, Region
ORDER BY Date, Region;

# Exception Report: Top Cost-Overrun Departments (>10% Over Budget)
SELECT 
    Region,
    Department,
    Account,
    COUNT(*) AS Overrun_Months,
    ROUND(SUM(Actual_INR - Budget_INR), 2) AS Total_Overspend_INR
FROM fpa_financials
WHERE Category IN ('COGS', 'OPEX') 
  AND Actual_INR > Budget_INR * 1.10
GROUP BY Region, Department, Account
ORDER BY Total_Overspend_INR DESC;
