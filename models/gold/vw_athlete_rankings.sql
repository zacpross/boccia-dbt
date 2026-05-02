-- models/gold/vw_athlete_rankings.sql
{{ config(materialized='view') }}

SELECT
    a.athlete_key,
    a.license_number,
    a.athlete_name,
    a.country,
    a.ioc_code,
    a.classification_name,
    a.gender,
    rs.ranking_id,
    rs.ranking_date,
    rs.current_position,
    rs.position_change,
    rs.total_points,
    rs.events_competed
FROM {{ ref('fact_ranking_snapshot') }} rs
JOIN {{ ref('dim_athlete') }} a
    ON rs.athlete_key = a.athlete_key
    