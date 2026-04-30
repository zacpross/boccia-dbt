WITH source AS (
    SELECT DISTINCT
        EVENT_ID,
        EVENT_NAME,
        EVENT_CALENDAR_DATE::DATE                           AS event_date,
        YEAR(EVENT_CALENDAR_DATE::DATE)                    AS event_year,
        CASE
            WHEN EVENT_NAME ILIKE '%Paralympic Games%'     THEN 'Paralympic Games'
            WHEN EVENT_NAME ILIKE '%World Championship%'   THEN 'World Championship'
            WHEN EVENT_NAME ILIKE '%Regional Championship%' THEN 'Regional Championship'
            WHEN EVENT_NAME ILIKE '%World Cup%'            THEN 'World Cup'
            WHEN EVENT_NAME ILIKE '%Challenger%'           THEN 'Challenger'
            ELSE 'Other'
        END                                                AS event_type,
        SPLIT_PART(EVENT_NAME, ' ', 1)                     AS event_location,
        ORGANIZATION_CODE,
        COUNTRY_NAME,
        REF_URL
    FROM cat_db.bronze.entrants_standing_in_bracket
    WHERE EVENT_ID IS NOT NULL
)

SELECT * FROM source