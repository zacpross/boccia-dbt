-- models/gold/dim_athlete.sql
WITH source AS (
    SELECT
        LICENSE_NUMBER          AS license_number,
        ATHLETE_NAME            AS athlete_name,
        COUNTRY                 AS country,
        IOC_CODE                AS ioc_code,
        CLASSIFICATION_NAME     AS classification_name,
        CLASSIFICATION_CODE     AS classification_code,
        GENDER                  AS gender
    FROM {{ ref('stg_athletes') }}
)

SELECT
    {{ dbt_utils.generate_surrogate_key(['license_number', 'classification_name']) }}   AS athlete_key,
    license_number,
    athlete_name,
    country,
    ioc_code,
    classification_name,
    classification_code,
    gender,
    CURRENT_DATE                AS effective_from_date,
    '9999-12-31'::DATE          AS effective_to_date,
    TRUE                        AS is_current
FROM source
