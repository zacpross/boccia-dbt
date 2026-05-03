-- Load raw files from stage into bronze tables
-- In production this would be handled by Snowpipe or a scheduled Task

USE DATABASE cat_db;

COPY INTO bronze.entrants_standing_in_bracket
FROM @BOCCIA_SOURCE_DATA.TECH_ASSESSMENT.SAMPLE_DATA/sample01_ENTRANTS_STANDING_IN_BRACKET.csv
FILE_FORMAT = (FORMAT_NAME = 'cat_db.bronze.csv_format');

COPY INTO bronze.event_final_standings
FROM @BOCCIA_SOURCE_DATA.TECH_ASSESSMENT.SAMPLE_DATA/sample02_EVENT_FINAL_STANDINGS.csv
FILE_FORMAT = (FORMAT_NAME = 'cat_db.bronze.csv_format');

COPY INTO bronze.matches_incl_knockout
FROM @BOCCIA_SOURCE_DATA.TECH_ASSESSMENT.SAMPLE_DATA/sample03_MATCHES_INCL_KNOCKOUT_BY_ENTRANT.csv
FILE_FORMAT = (FORMAT_NAME = 'cat_db.bronze.csv_format');

COPY INTO bronze.ranking_json
FROM @BOCCIA_SOURCE_DATA.TECH_ASSESSMENT.SAMPLE_DATA/boccia_ranking.json
FILE_FORMAT = (FORMAT_NAME = 'cat_db.bronze.json_format')
FORCE = TRUE;