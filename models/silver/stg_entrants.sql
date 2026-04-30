-- models/silver/stg_entrants.sql
WITH source AS (
    SELECT DISTINCT
        ENTRANT_ID,
        ENTRANT_NAME,
        COUNTRY,
        ENTRANT_TYPE
    FROM cat_db.bronze.event_final_standings
    WHERE ENTRANT_ID IS NOT NULL
),

parsed AS (
    SELECT
        ENTRANT_ID,
        ARRAY_TO_STRING(
            ARRAY_AGG(name.value::VARCHAR),
            ' & '
        ) AS entrant_name,
        COUNTRY,
        ENTRANT_TYPE
    FROM source,
    LATERAL FLATTEN(input => TRY_PARSE_JSON(ENTRANT_NAME)) name
    GROUP BY ENTRANT_ID, COUNTRY, ENTRANT_TYPE
)

SELECT * FROM parsed