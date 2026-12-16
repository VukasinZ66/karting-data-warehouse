-- Monthly revenue and cumulative revenue growth
SELECT year,
       month,
       year||'-'||month as period,
       month_revenue,
       previous_month_revenue,
       month_revenue - previous_month_revenue as difference_revenue,
       SUM(month_revenue) OVER(
        ORDER BY year,month
        ROWS UNBOUNDED PRECEDING
       ) as cumulative_revenue
FROM(
    SELECT t.year,
           t.month,
           LAG(SUM(fp.amount),1,0)OVER(
                ORDER BY t.year,t.month
           )as previous_month_revenue,
           SUM(fp.amount) as month_revenue
    FROM DW_FACT_PAYMENT fp
    JOIN DW_DIM_TIME t
        ON fp.time_key = t.time_key

    GROUP BY t.year,t.month
)
ORDER BY year,month;
