WITH source AS (
    SELECT
        EVENT_ID,
        EVENT_CATEGORY_ID,
        ENTRANT_ID,
        EVENT_CALENDAR_DATE::DATE   AS event_date,
        GROUP_NAME                  AS pool_name,
        POSITION,
        WINS,
        POINTS_DIFF,
        POINTS_FOR,
        ENDS_WON,
        PDIFF_MATCH,
        PDIFF_END
    FROM cat_db.bronze.entrants_standing_in_bracket
    WHERE ENTRANT_ID IS NOT NULL
)

SELECT * FROM source