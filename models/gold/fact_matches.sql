-- models/gold/fact_matches.sql
WITH source AS (
    SELECT
        EVENT_ID,
        EVENT_CATEGORY_ID,
        ENTRANT_ID,
        event_date,
        MATCH_ID,
        ROUND_NAME,
        ENTRANT_POINTS,
        entrant_won,
        is_draw
    FROM {{ ref('stg_matches') }}
)

SELECT
    {{ dbt_utils.generate_surrogate_key(['EVENT_ID', 'EVENT_CATEGORY_ID', 'ENTRANT_ID', 'MATCH_ID']) }}     AS match_key,
    {{ dbt_utils.generate_surrogate_key(['EVENT_ID']) }}                                                    AS event_key,
    {{ dbt_utils.generate_surrogate_key(['EVENT_CATEGORY_ID']) }}                                           AS event_category_key,
    {{ dbt_utils.generate_surrogate_key(['ENTRANT_ID']) }}                                                  AS entrant_key,
    TO_NUMBER(TO_CHAR(event_date, 'YYYYMMDD'))                                                              AS date_key,
    MATCH_ID                AS match_id,
    ROUND_NAME              AS round_name,
    ENTRANT_POINTS          AS entrant_points,
    entrant_won,
    is_draw
FROM source
