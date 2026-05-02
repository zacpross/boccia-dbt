-- models/gold/vw_event_results_full.sql
{{ config(materialized='view') }}

SELECT
    e.event_name,
    e.event_date,
    e.event_type,
    ec.classification_name      AS category_name,
    ent.entrant_name,
    ent.country,
    ent.entrant_type,
    fer.finishing_rank,
    fer.pool_points,
    fer.knockout_progress,
    fer.total_points,
    fps.pool_name,
    fps.position                AS pool_position,
    fps.wins,
    fps.points_diff,
    fps.points_for
FROM {{ ref('fact_event_results') }} fer
JOIN {{ ref('dim_event_category') }} ec
    ON fer.event_category_key = ec.event_category_key
JOIN {{ ref('dim_event') }} e
    ON fer.event_key = e.event_key
JOIN {{ ref('dim_entrant') }} ent
    ON fer.entrant_key = ent.entrant_key
LEFT JOIN {{ ref('fact_pool_standings') }} fps
    ON fer.entrant_key = fps.entrant_key
    AND fer.event_category_key = fps.event_category_key
    