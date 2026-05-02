WITH source AS (
    SELECT
        EVENT_ID,
        EVENT_NAME,
        EVENT_CALENDAR_DATE::DATE                               AS event_date,
        YEAR(EVENT_CALENDAR_DATE::DATE)                         AS event_year,
        CASE
            WHEN EVENT_NAME ILIKE '%Paralympic Games%'              THEN 'Paralympic Games'
            WHEN EVENT_NAME ILIKE '%Paralympic Qualification%'      THEN 'Paralympic Qualification'
            WHEN EVENT_NAME ILIKE '%Parapan American Games%'        THEN 'Parapan American Games'
            WHEN EVENT_NAME ILIKE '%Para Games%'                    THEN 'Para Games'
            WHEN EVENT_NAME ILIKE '%Para Youth Games%'              THEN 'Para Games'
            WHEN EVENT_NAME ILIKE '%Asian Para Games%'              THEN 'Para Games'
            WHEN EVENT_NAME ILIKE '%World Boccia Cup%'              THEN 'World Cup'
            WHEN EVENT_NAME ILIKE '%World Championship%'            THEN 'World Championship'
            WHEN EVENT_NAME ILIKE '%World Boccia Championship%'     THEN 'World Championship'
            WHEN EVENT_NAME ILIKE '%Para Championship%'             THEN 'World Championship'
            WHEN EVENT_NAME ILIKE '%Regional Championship%'         THEN 'Regional Championship'
            WHEN EVENT_NAME ILIKE '%Africa Regional%'               THEN 'Regional Championship'
            WHEN EVENT_NAME ILIKE '%European Championship%'         THEN 'Regional Championship'
            WHEN EVENT_NAME ILIKE '%Asia-Oceania%'                  THEN 'Regional Championship'
            WHEN EVENT_NAME ILIKE '%Americas Regional%'             THEN 'Regional Championship'
            WHEN EVENT_NAME ILIKE '%African Regional%'              THEN 'Regional Championship'
            WHEN EVENT_NAME ILIKE '%Challenger%'                    THEN 'Challenger'
            ELSE 'Other'
        END AS event_type,
        SPLIT_PART(EVENT_NAME, ' ', 1)                          AS event_location
    FROM cat_db.bronze.entrants_standing_in_bracket
    WHERE EVENT_ID IS NOT NULL
    QUALIFY ROW_NUMBER() OVER (PARTITION BY EVENT_ID ORDER BY EVENT_CALENDAR_DATE::DATE ASC) = 1
)

SELECT * FROM source