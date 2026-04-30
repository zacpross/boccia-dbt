-- models/gold/dim_event_category.sql
WITH source AS (
    SELECT
        EVENT_CATEGORY_ID           AS event_category_id,
        EVENT_ID                    AS event_id,
        CLASSIFICATION_NAME         AS classification_name,
        pool_structure,
        bracket_count,
        total_entrants
    FROM {{ ref('stg_event_categories') }}
)

SELECT
    {{ dbt_utils.generate_surrogate_key(['event_category_id']) }}   AS event_category_key,
    event_category_id,
    {{ dbt_utils.generate_surrogate_key(['event_id']) }}            AS event_key,
    classification_name,
    pool_structure,
    bracket_count,
    total_entrants
FROM source
