WITH raw AS (
    SELECT raw_data FROM cat_db.bronze.ranking_json
),

flattened AS (
    SELECT DISTINCT
        a.value:license::VARCHAR            AS license_number,
        a.value:name::VARCHAR               AS athlete_name,
        a.value:country::VARCHAR            AS country,
        a.value:ioc::VARCHAR                AS ioc_code,
        a.value:classification::NUMBER      AS classification_code,
        g.value:key::VARCHAR                AS classification_name,
        CASE 
            WHEN a.value:gender::NUMBER = 1 THEN 'Male'
            WHEN a.value:gender::NUMBER = 2 THEN 'Female'
            ELSE 'Unknown' 
        END                                 AS gender
    FROM raw,
    LATERAL FLATTEN(input => raw_data:grouped) g,
    LATERAL FLATTEN(input => g.value:value) a
)

SELECT * FROM flattened