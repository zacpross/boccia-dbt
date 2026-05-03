-- Run once on initial deployment
-- Creates the three-layer schema architecture

USE ROLE cat;
USE WAREHOUSE cat_wh;
USE DATABASE cat_db;

CREATE SCHEMA IF NOT EXISTS bronze;
CREATE SCHEMA IF NOT EXISTS silver;
CREATE SCHEMA IF NOT EXISTS gold;