-- models/gold/dim_event_mapping.sql
WITH ranking_events AS (
    SELECT DISTINCT
        event_name          AS ranking_event_name,
        MIN(event_date)     AS event_date
    FROM {{ ref('stg_ranking_points') }}
    WHERE event_name IS NOT NULL
    GROUP BY event_name
),

warehouse_events AS (
    SELECT
        event_key,
        event_name,
        event_date
    FROM {{ ref('dim_event') }}
),

exact_matches AS (
    SELECT
        r.ranking_event_name,
        w.event_key::VARCHAR        AS event_key,
        'exact'                     AS match_type,
        1.00                        AS match_confidence
    FROM ranking_events r
    JOIN warehouse_events w
        ON LOWER(TRIM(r.ranking_event_name)) = LOWER(TRIM(w.event_name))
),

fuzzy_matches AS (
    SELECT
        r.ranking_event_name,
        w.event_key::VARCHAR        AS event_key,
        'fuzzy'                     AS match_type,
        ROUND(
            1 - (EDITDISTANCE(LOWER(r.ranking_event_name), LOWER(w.event_name)) /
            NULLIF(GREATEST(LENGTH(r.ranking_event_name), LENGTH(w.event_name)), 0))
        , 2)                        AS match_confidence
    FROM ranking_events r
    JOIN warehouse_events w
        ON ROUND(
            1 - (EDITDISTANCE(LOWER(r.ranking_event_name), LOWER(w.event_name)) /
            NULLIF(GREATEST(LENGTH(r.ranking_event_name), LENGTH(w.event_name)), 0))
        , 2) >= 0.85
),

best_matches AS (
    SELECT * FROM exact_matches
    UNION ALL
    SELECT f.* FROM fuzzy_matches f
    LEFT JOIN exact_matches e ON f.ranking_event_name = e.ranking_event_name
    WHERE e.ranking_event_name IS NULL
),

unmatched AS (
    SELECT
        r.ranking_event_name,
        NULL::VARCHAR               AS event_key,
        'unmatched'                 AS match_type,
        0.00                        AS match_confidence
    FROM ranking_events r
    LEFT JOIN best_matches b ON r.ranking_event_name = b.ranking_event_name
    WHERE b.ranking_event_name IS NULL
),

combined AS (
    SELECT * FROM best_matches
    UNION ALL
    SELECT * FROM unmatched
)

SELECT
    {{ dbt_utils.generate_surrogate_key(['ranking_event_name']) }}  AS event_mapping_key,
    ranking_event_name,
    event_key,
    match_type,
    match_confidence,
    CASE
        WHEN match_type = 'exact'       THEN TRUE
        WHEN match_confidence >= 0.95   THEN TRUE
        ELSE FALSE
    END                                                             AS validated,
    NULL::VARCHAR                                                   AS validated_by,
    NULL::DATE                                                      AS validated_date,
    NULL::VARCHAR                                                   AS notes,
    CURRENT_TIMESTAMP                                               AS created_date,
    CURRENT_TIMESTAMP                                               AS updated_date
FROM combined
QUALIFY ROW_NUMBER() OVER (
    PARTITION BY ranking_event_name
    ORDER BY match_confidence DESC
) = 1