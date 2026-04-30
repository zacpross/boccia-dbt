-- models/gold/dim_bridge_entrant_athlete.sql
WITH entrant_athletes AS (
    SELECT
        ENTRANT_ID,
        a.value::VARCHAR            AS athlete_source_name,
        i.value::VARCHAR            AS athlete_source_id,
        a.index + 1                 AS sequence
    FROM {{ ref('stg_event_results') }},
    LATERAL FLATTEN(input => TRY_PARSE_JSON(ATH_NAMES)) a,
    LATERAL FLATTEN(input => TRY_PARSE_JSON(ATH_IDS)) i
    WHERE a.index = i.index
),

deduped AS (
    SELECT DISTINCT
        ENTRANT_ID,
        athlete_source_name,
        athlete_source_id,
        sequence
    FROM entrant_athletes
),

with_keys AS (
    SELECT
        {{ dbt_utils.generate_surrogate_key(['d.ENTRANT_ID']) }}     AS entrant_key,
        d.athlete_source_id,
        d.athlete_source_name,
        d.sequence,
        CASE WHEN d.sequence = 1 AND COUNT(*) OVER (PARTITION BY d.ENTRANT_ID) = 1
            THEN 'individual'
            ELSE 'member'
        END                                                          AS role,
        a.athlete_key,
        CASE
            WHEN LOWER(TRIM(d.athlete_source_name)) = LOWER(TRIM(a.athlete_name))
                THEN 'exact'
            WHEN ROUND(
                1 - (EDITDISTANCE(LOWER(d.athlete_source_name), LOWER(a.athlete_name)) /
                NULLIF(GREATEST(LENGTH(d.athlete_source_name), LENGTH(a.athlete_name)), 0))
            , 2) >= 0.90
                THEN 'fuzzy'
            ELSE 'unmatched'
        END                                                          AS match_confidence
    FROM deduped d
    LEFT JOIN {{ ref('dim_athlete') }} a
        ON LOWER(TRIM(d.athlete_source_name)) = LOWER(TRIM(a.athlete_name))
        OR ROUND(
            1 - (EDITDISTANCE(LOWER(d.athlete_source_name), LOWER(a.athlete_name)) /
            NULLIF(GREATEST(LENGTH(d.athlete_source_name), LENGTH(a.athlete_name)), 0))
        , 2) >= 0.90
)

SELECT
    entrant_key,
    athlete_key,
    athlete_source_id,
    athlete_source_name,
    sequence,
    role,
    match_confidence
FROM with_keys
