WITH source AS (
    SELECT DISTINCT
        ENTRANT_ID,
        ENTRANT_NAME,
        COUNTRY,
        ENTRANT_TYPE
    FROM cat_db.bronze.event_final_standings
    WHERE ENTRANT_ID IS NOT NULL
)

SELECT * FROM source