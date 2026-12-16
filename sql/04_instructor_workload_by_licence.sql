-- Monthly instructor workload by licence type
SELECT lt.licence_type,
       t.year,
       t.month,
       year||'-'||month as period,
       SUM(fi.hours_of_work) as total_hours_worked,
       COUNT(DISTINCT fi.instructor_key) as total_instructors,
       RANK() OVER(
       PARTITION BY t.year,t.month
       ORDER BY SUM(fi.hours_of_work) DESC) as workload_rank

FROM fact_instructor_usage fi
    JOIN dw_dim_time t
        ON fi.time_key = t.time_key
    JOIN dw_dim_instructor i
        ON fi.instructor_key = i.instructor_key
    JOIN dw_dim_licence_type lt
        ON i.licence_type_key = lt.licence_type_key
GROUP BY lt.licence_type,
         year,
         month
ORDER BY
       t.year,
       t.month,
       total_hours_worked DESC;
