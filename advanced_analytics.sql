WITH MonthlySales AS (
    SELECT 
        strftime('%Y-%m', InvoiceDate) AS Month,
        SUM(Total) AS MonthlyRevenue
    FROM Invoice
    GROUP BY strftime('%Y-%m', InvoiceDate)
),
GrowthCalc AS (
    SELECT
        Month,
        MonthlyRevenue,
        LAG(MonthlyRevenue) OVER (ORDER BY Month) AS PreviousMonthRevenue
    FROM MonthlySales
)
SELECT
    Month,
    MonthlyRevenue,
    ROUND(
        ((MonthlyRevenue - PreviousMonthRevenue) * 100.0 / PreviousMonthRevenue),
        2
    ) AS MoMGrowthPercentage
FROM GrowthCalc
WHERE PreviousMonthRevenue IS NOT NULL;
