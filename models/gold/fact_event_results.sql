-- models/gold/fact_event_results.sql
WITH source AS (
    SELECT
        EVENT_ID,
        EVENT_CATEGORY_ID,
        ENTRANT_ID,
        FINISHING_RANK,
        pool_points,
        knockout_progress,
        total_points
    FROM {{ ref('stg_event_results') }}
),

with_keys AS (
    SELECT
        {{ dbt_utils.generate_surrogate_key(['s.EVENT_ID', 's.EVENT_CATEGORY_ID', 's.ENTRANT_ID']) }}   AS result_key,
        {{ dbt_utils.generate_surrogate_key(['s.EVENT_ID']) }}                                          AS event_key,
        {{ dbt_utils.generate_surrogate_key(['s.EVENT_CATEGORY_ID']) }}                                 AS event_category_key,
        {{ dbt_utils.generate_surrogate_key(['s.ENTRANT_ID']) }}                                        AS entrant_key,
        e.date_key,
        s.FINISHING_RANK            AS finishing_rank,
        s.pool_points,
        s.knockout_progress,
        s.total_points
    FROM source s
    LEFT JOIN {{ ref('dim_event') }} e
        ON {{ dbt_utils.generate_surrogate_key(['s.EVENT_ID']) }} = e.event_key
)

SELECT * FROM with_keys
