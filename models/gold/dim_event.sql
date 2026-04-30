WITH source AS (
    SELECT
        EVENT_ID                                        AS event_id,
        EVENT_NAME                                      AS event_name,
        event_type,
        event_location,
        event_date,
        event_year
    FROM {{ ref('stg_events') }}
)

SELECT
    {{ dbt_utils.generate_surrogate_key(['event_id']) }} AS event_key,
    event_id,
    event_name,
    event_type,
    event_location,
    event_date,
    event_year,
    TO_NUMBER(TO_CHAR(event_date, 'YYYYMMDD'))           AS date_key
FROM source