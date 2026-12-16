-- Monthly number of sessions per ride-plan price category
SELECT price_category,
       year,
       month,
       year ||'-'|| month as period,
       total_sessions,
       session_rank

FROM(
     SELECT rp.price_category as price_category,
            t.year as year,
            t.month as month,
            COUNT(rp.ride_plan_key) as total_sessions,
            RANK() OVER(
                PARTITION BY year,month
                ORDER BY COUNT(rp.ride_plan_key) DESC
            ) as session_rank
    FROM fact_weekly_ride_summary fw
        JOIN dw_dim_ride_plan rp
            ON rp.ride_plan_key = fw.ride_plan_key
        JOIN dw_dim_time t
            ON t.time_key = fw.time_key
    GROUP BY price_category, year,month
    )
    ORDER BY year,month, session_rank;
