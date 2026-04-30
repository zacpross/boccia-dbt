-- models/gold/fact_ranking_points.sql
WITH source AS (
    SELECT
        license_number,
        ranking_id,
        event_name,
        event_date::DATE            AS event_date,
        coefficient,
        points_earned,
        finish_position,
        is_eligible
    FROM {{ ref('stg_ranking_points') }}
),

with_keys AS (
    SELECT
        {{ dbt_utils.generate_surrogate_key(['s.ranking_id', 's.license_number', 's.event_name']) }}    AS point_key,
        a.athlete_key,
        s.ranking_id,
        s.event_name,
        s.event_date,
        m.event_key,
        s.coefficient,
        s.points_earned,
        s.finish_position,
        s.is_eligible
    FROM source s
    LEFT JOIN {{ ref('dim_athlete') }} a
        ON s.license_number = a.license_number
        AND a.is_current = TRUE
    LEFT JOIN {{ ref('dim_event_mapping') }} m
        ON s.event_name = m.ranking_event_name
)

SELECT * FROM with_keys
