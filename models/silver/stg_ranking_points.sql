WITH raw AS (
    SELECT raw_data FROM cat_db.bronze.ranking_json
),

flattened AS (
    SELECT
        g.value:key::VARCHAR                AS classification_name,
        a.value:license::VARCHAR            AS license_number,
        a.value:rankingId::NUMBER           AS ranking_id,
        raw_data:date::TIMESTAMP            AS ranking_date,
        p.value:event::VARCHAR              AS event_name,
        p.value:date::TIMESTAMP             AS event_date,
        p.value:coefficient::FLOAT          AS coefficient,
        p.value:total::FLOAT                AS points_earned,
        p.value:position::NUMBER            AS finish_position,
        p.value:eligible::BOOLEAN           AS is_eligible,
        p.value:exception::BOOLEAN          AS is_exception,
        p.value:reason::VARCHAR             AS exception_reason
    FROM raw,
    LATERAL FLATTEN(input => raw_data:grouped) g,
    LATERAL FLATTEN(input => g.value:value) a,
    LATERAL FLATTEN(input => a.value:points) p
)

SELECT * FROM flattened