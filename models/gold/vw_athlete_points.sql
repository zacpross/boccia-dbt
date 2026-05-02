-- models/gold/vw_athlete_points.sql
{{ config(materialized='view') }}

SELECT
    a.athlete_key,
    a.license_number,
    a.athlete_name,
    a.country,
    a.classification_name,
    a.gender,
    rp.ranking_id,
    rp.event_name,
    rp.event_date,
    rp.coefficient,
    rp.points_earned,
    rp.finish_position,
    rp.is_eligible
FROM {{ ref('fact_ranking_points') }} rp
JOIN {{ ref('dim_athlete') }} a
    ON rp.athlete_key = a.athlete_key