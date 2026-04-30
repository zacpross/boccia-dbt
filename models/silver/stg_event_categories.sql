WITH source AS (
    SELECT DISTINCT
        EVENT_CATEGORY_ID,
        EVENT_ID,
        CLASSIFICATION_NAME,
        POOL_INFO                                          AS pool_structure,
        EVENT_BRACKET_COUNT                                AS bracket_count,
        BACKET_ENTRANTS_COUNT                              AS total_entrants,
        EVENT_GROUP_NAME
    FROM cat_db.bronze.entrants_standing_in_bracket
    WHERE EVENT_CATEGORY_ID IS NOT NULL
)

SELECT * FROM source