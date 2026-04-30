-- models/gold/dim_entrant.sql
WITH source AS (
    SELECT
        ENTRANT_ID      AS entrant_id,
        ENTRANT_NAME    AS entrant_name,
        COUNTRY         AS country,
        ENTRANT_TYPE    AS entrant_type
    FROM {{ ref('stg_entrants') }}
)

SELECT
    {{ dbt_utils.generate_surrogate_key(['entrant_id']) }}  AS entrant_key,
    entrant_id,
    entrant_name,
    country,
    entrant_type
FROM source
