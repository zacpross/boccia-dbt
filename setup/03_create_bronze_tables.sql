-- Bronze tables - raw data as received from source

USE DATABASE cat_db;
USE SCHEMA bronze;

CREATE OR REPLACE TABLE bronze.entrants_standing_in_bracket (
    EVENT_NAME              VARCHAR,
    EVENT_CALENDAR_DATE     VARCHAR,
    EVENT_GROUP_NAME        VARCHAR,
    CLASSIFICATION_NAME     VARCHAR,
    POOL_INFO               VARCHAR,
    EVENT_BRACKET_COUNT     NUMBER,
    BACKET_ENTRANTS_COUNT   NUMBER,
    EVENT_ID                NUMBER,
    EVENT_CATEGORY_ID       NUMBER,
    GROUP_NAME              VARCHAR,
    POSITION                NUMBER,
    BIB_NUMBER              NUMBER,
    ENTRANT_ID              NUMBER,
    WINS                    NUMBER,
    POINTS_DIFF             NUMBER,
    POINTS_FOR              NUMBER,
    ENDS_WON                NUMBER,
    PDIFF_MATCH             NUMBER,
    PDIFF_END               NUMBER,
    STAGE_ID                NUMBER,
    ORGANIZATION_ID         NUMBER,
    ORGANIZATION_CODE       VARCHAR,
    COUNTRY_NAME            VARCHAR,
    REF_URL                 VARCHAR,
    ATH_IDS                 VARCHAR,
    ATH_NAMES               VARCHAR,
    ENTRANT_TYPE            VARCHAR,
    ATHLETE_NAME            VARCHAR,
    VS_RECORDS              VARCHAR
);

CREATE OR REPLACE TABLE bronze.event_final_standings (
    EVENT_ID                        NUMBER,
    EVENT_CATEGORY_ID               NUMBER,
    FINISHING_RANK                  NUMBER,
    ENTRANT_ID                      NUMBER,
    ENTRANT_BIB_NUMBER              NUMBER,
    ENTRANT_NAME                    VARCHAR,
    COUNTRY                         VARCHAR,
    POOL_POINTS_POINTS              NUMBER(10,2),
    POOL_POINTS_NORMALIZATION       NUMBER(10,2),
    POOL_POINTS_BONUS               NUMBER(10,2),
    KNOCKOUT_POINTS_PROGRESS        NUMBER(10,2),
    KNOCKOUT_POINTS_KNOCKOUTS       NUMBER(10,2),
    KNOCKOUT_POINTS_PARTICIPATION   NUMBER(10,2),
    TOTAL                           NUMBER(10,2),
    GENDER                          NUMBER,
    CLASSIFICATION                  NUMBER,
    ATH_IDS                         VARCHAR,
    ATH_NAMES                       VARCHAR,
    ENTRANT_TYPE                    VARCHAR
);

CREATE OR REPLACE TABLE bronze.matches_incl_knockout (
    EVENT_NAME              VARCHAR,
    EVENT_CALENDAR_DATE     VARCHAR,
    EVENT_GROUP_NAME        VARCHAR,
    CLASSIFICATION_NAME     VARCHAR,
    POOL_INFO               VARCHAR,
    EVENT_BRACKET_COUNT     NUMBER,
    BACKET_ENTRANTS_COUNT   NUMBER,
    EVENT_ID                NUMBER,
    EVENT_CATEGORY_ID       NUMBER,
    GROUP_NAME              VARCHAR,
    ROUND_ID                NUMBER,
    ROUND_NAME              VARCHAR,
    NUMBER_IN_ROUND         NUMBER,
    ENTRANT_BIB_NUMBER      NUMBER,
    ENTRANT_ID              NUMBER,
    ENTRANT_ORG_COUNTRY     VARCHAR,
    ENTRANT_POINTS          NUMBER,
    ENTRANT_WIN             VARCHAR,
    ENTRANT_IN_MATCH        VARCHAR,
    ENTRANT_MATCH_ID        VARCHAR,
    IS_DRAW                 VARCHAR,
    MATCH_ID                VARCHAR,
    COURT_ID                NUMBER,
    STAGE_ID                NUMBER,
    ROUND_TYPE              NUMBER,
    ROUND_ORDERING          NUMBER,
    ENTRANT_NAME            VARCHAR,
    ATH_IDS                 VARCHAR,
    ATH_NAMES               VARCHAR,
    ENTRANT_TYPE            VARCHAR,
    ENDS_WON_DETAIL         VARCHAR,
    REF_URL                 VARCHAR
);

CREATE OR REPLACE TABLE bronze.ranking_json (
    raw_data VARIANT
);