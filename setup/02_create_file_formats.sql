-- Create reusable file formats for loading from stage

USE DATABASE cat_db;
USE SCHEMA bronze;

CREATE OR REPLACE FILE FORMAT bronze.csv_format
    TYPE = 'CSV'
    FIELD_OPTIONALLY_ENCLOSED_BY = '"'
    SKIP_HEADER = 1
    NULL_IF = ('', 'NULL')
    EMPTY_FIELD_AS_NULL = TRUE
    TRIM_SPACE = TRUE;

CREATE OR REPLACE FILE FORMAT bronze.json_format
    TYPE = 'JSON'
    STRIP_OUTER_ARRAY = FALSE;