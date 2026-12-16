-- Top 10 drivers by fastest lap
SELECT driver_name,
       best_lap_time,
       race_name,
       race_date,
       position,
       RANK() OVER(
        ORDER BY best_lap_time ASC
       ) AS best_lap_time_rank,
       DENSE_RANK() OVER(
        ORDER BY best_lap_time ASC
        ) AS best_lap_time_dense_rank
FROM(
    SELECT d.first_name||' '||d.last_name as driver_name,
           fp.laps_time_best as best_lap_time,
           fp.position as position,
           re.name as race_name,
           t.full_date as race_date

    FROM FACT_RACE_PARTICIPATION fp
    JOIN DW_DIM_DRIVER d
        ON fp.DRIVER_KEY = d.DRIVER_KEY
    JOIN DW_DIM_RACE_EVENT re
        ON fp.race_event_key = re.race_event_key
    JOIN DW_DIM_TIME t
        ON fp.time_key = t.time_key

)ranked_data
ORDER BY best_lap_time ASC
FETCH FIRST 10 ROWS ONLY;
