-- models/gold/vw_athlete_event_results.sql
{{ config(materialized='view') }}

SELECT
    a.athlete_name,
    a.country,
    a.classification_name,
    a.gender,
    e.event_name,
    e.event_date,
    e.event_type,
    ec.classification_name      AS category_name,
    fer.finishing_rank          AS finish_position,
    fer.pool_points,
    fer.knockout_progress,
    fer.total_points            AS points_earned
FROM {{ ref('fact_event_results') }} fer
JOIN {{ ref('dim_event_category') }} ec
    ON fer.event_category_key = ec.event_category_key
JOIN {{ ref('dim_event') }} e
    ON fer.event_key = e.event_key
JOIN {{ ref('dim_entrant') }} ent
    ON fer.entrant_key = ent.entrant_key
JOIN {{ ref('dim_bridge_entrant_athlete') }} b
    ON ent.entrant_key = b.entrant_key
JOIN {{ ref('dim_athlete') }} a
    ON b.athlete_key = a.athlete_key
WHERE b.match_confidence IN ('exact', 'fuzzy')

