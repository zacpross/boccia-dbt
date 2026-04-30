-- models/gold/dim_date.sql
WITH date_spine AS (
    SELECT
        DATEADD(day, seq4(), '2000-01-01'::DATE) AS full_date
    FROM TABLE(GENERATOR(ROWCOUNT => 36525))
)

SELECT
    TO_NUMBER(TO_CHAR(full_date, 'YYYYMMDD'))   AS date_key,
    full_date,
    YEAR(full_date)                              AS year,
    CASE
        WHEN MONTH(full_date) BETWEEN 1 AND 3  THEN 'Q1'
        WHEN MONTH(full_date) BETWEEN 4 AND 6  THEN 'Q2'
        WHEN MONTH(full_date) BETWEEN 7 AND 9  THEN 'Q3'
        ELSE                                        'Q4'
    END                                          AS quarter,
    MONTH(full_date)                             AS month,
    MONTHNAME(full_date)                         AS month_name,
    WEEKOFYEAR(full_date)                        AS week,
    DAYOFYEAR(full_date)                         AS day_of_year
FROM date_spine
WHERE full_date <= '2100-12-31'
