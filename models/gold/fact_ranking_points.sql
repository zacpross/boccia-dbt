-- models/gold/fact_ranking_points.sql
WITH source AS (
    SELECT
        classification_name,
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
        {{ dbt_utils.generate_surrogate_key(['s.license_number', 's.ranking_id', 's.classification_name', 's.event_name']) }}  AS point_key,
        rs.athlete_key,
        s.license_number,
        s.classification_name,
        s.ranking_id,
        s.event_name,
        s.event_date,
        m.event_key,
        s.coefficient,
        s.points_earned,
        s.finish_position,
        s.is_eligible
    FROM source s
    LEFT JOIN {{ ref('fact_ranking_snapshot') }} rs
        ON s.license_number = rs.license_number
        AND s.ranking_id = rs.ranking_id
        AND s.classification_name = rs.classification_name
    LEFT JOIN {{ ref('dim_event_mapping') }} m
        ON s.event_name = m.ranking_event_name
)

SELECT * FROM with_keys