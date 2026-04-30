WITH raw AS (
    SELECT raw_data FROM cat_db.bronze.ranking_json
),

flattened AS (
    SELECT
        a.value:license::VARCHAR            AS license_number,
        a.value:rankingId::NUMBER           AS ranking_id,
        raw_data:date::TIMESTAMP            AS ranking_date,
        g.value:key::VARCHAR                AS classification_name,
        a.value:position::NUMBER            AS position,
        a.value:total::FLOAT                AS total_points,
        a.value:events::NUMBER              AS events_competed,
        a.value:previous::NUMBER            AS previous_position
    FROM raw,
    LATERAL FLATTEN(input => raw_data:grouped) g,
    LATERAL FLATTEN(input => g.value:value) a
)

SELECT * FROM flattened
