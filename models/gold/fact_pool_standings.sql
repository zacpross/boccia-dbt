-- models/gold/fact_pool_standings.sql
WITH source AS (
    SELECT
        EVENT_ID,
        EVENT_CATEGORY_ID,
        ENTRANT_ID,
        event_date,
        pool_name,
        POSITION,
        WINS,
        POINTS_DIFF,
        POINTS_FOR
    FROM {{ ref('stg_pool_standings') }}
)

SELECT
    {{ dbt_utils.generate_surrogate_key(['EVENT_ID', 'EVENT_CATEGORY_ID', 'ENTRANT_ID', 'pool_name']) }}    AS pool_key,
    {{ dbt_utils.generate_surrogate_key(['EVENT_ID']) }}                                                    AS event_key,
    {{ dbt_utils.generate_surrogate_key(['EVENT_CATEGORY_ID']) }}                                           AS event_category_key,
    {{ dbt_utils.generate_surrogate_key(['ENTRANT_ID']) }}                                                  AS entrant_key,
    TO_NUMBER(TO_CHAR(event_date, 'YYYYMMDD'))                                                              AS date_key,
    pool_name,
    POSITION                AS position,
    WINS                    AS wins,
    POINTS_DIFF             AS points_diff,
    POINTS_FOR              AS points_for
FROM source
