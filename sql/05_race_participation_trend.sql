-- Month-over-month change in race participation
SELECT total_participations,
       year,
       month,
       year||'-'||month as period,
       LAG(total_participations,1,0) OVER(ORDER BY year,month) as total_participations_previous_month,
       total_participations - LAG(total_participations,1,0) OVER(ORDER BY year,month) as participation_diff
FROM(
    SELECT COUNT(fp.race_participation_key) as total_participations,
                t.year,
                t.month
    FROM fact_race_participation fp
        JOIN dw_dim_time t
            ON fp.time_key = t.time_key

    WHERE t.year>2023
    GROUP BY year,month
)
Order by year, month;
