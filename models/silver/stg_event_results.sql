WITH source AS (
    SELECT
        EVENT_ID,
        EVENT_CATEGORY_ID,
        ENTRANT_ID,
        FINISHING_RANK,
        POOL_POINTS_POINTS          AS pool_points,
        POOL_POINTS_NORMALIZATION   AS pool_points_normalization,
        POOL_POINTS_BONUS           AS pool_points_bonus,
        KNOCKOUT_POINTS_PROGRESS    AS knockout_progress,
        KNOCKOUT_POINTS_KNOCKOUTS   AS knockout_knockouts,
        KNOCKOUT_POINTS_PARTICIPATION AS knockout_participation,
        TOTAL                       AS total_points,
        GENDER,
        CLASSIFICATION,
        ATH_IDS,
        ATH_NAMES,
        ENTRANT_TYPE
    FROM cat_db.bronze.event_final_standings
    WHERE ENTRANT_ID IS NOT NULL
)

SELECT * FROM source