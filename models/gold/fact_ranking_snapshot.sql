-- models/gold/fact_ranking_snapshot.sql
WITH source AS (
    SELECT
        license_number,
        ranking_id,
        ranking_date,
        classification_name,
        position,
        total_points,
        events_competed,
        previous_position
    FROM {{ ref('stg_ranking_snapshots') }}
),

with_keys AS (
    SELECT
        {{ dbt_utils.generate_surrogate_key(['s.ranking_id', 's.license_number', 's.classification_name']) }}   AS ranking_key,
        a.athlete_key,
        s.license_number,
        s.ranking_id,
        s.ranking_date::DATE            AS ranking_date,
        s.classification_name,
        s.position                      AS current_position,
        CASE
            WHEN s.previous_position = 0 THEN NULL
            ELSE s.position - s.previous_position
        END                             AS position_change,
        s.total_points,
        s.events_competed
    FROM source s
    LEFT JOIN {{ ref('dim_athlete') }} a
        ON s.license_number = a.license_number
        AND s.classification_name = a.classification_name
        AND a.is_current = TRUE
)

SELECT * FROM with_keys