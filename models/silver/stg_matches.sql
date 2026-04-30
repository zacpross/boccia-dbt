WITH source AS (
    SELECT
        EVENT_ID,
        EVENT_CATEGORY_ID,
        ENTRANT_ID,
        EVENT_CALENDAR_DATE::DATE   AS event_date,
        ROUND_ID,
        ROUND_NAME,
        NUMBER_IN_ROUND,
        MATCH_ID,
        ENTRANT_POINTS,
        ENTRANT_WIN::BOOLEAN        AS entrant_won,
        IS_DRAW::BOOLEAN            AS is_draw,
        COURT_ID,
        ROUND_TYPE,
        ROUND_ORDERING
    FROM cat_db.bronze.matches_incl_knockout
    WHERE ENTRANT_ID IS NOT NULL
)

SELECT * FROM source