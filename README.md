# Boccia Performance Data Warehouse

Dimensional model implementing a hybrid star/snowflake schema for World Boccia ranking and event results data, built with dbt on Snowflake.

## Architecture

Data flows through three layers:

- **Bronze** — raw source tables loaded directly from the assessment dataset
- **Silver** — staged and cleaned models, JSON flattened to relational tables
- **Gold** — dimensional model (dimensions, facts, and views) optimised for BI consumption

## Models

**Dimensions:** `dim_athlete`, `dim_entrant`, `dim_event`, `dim_event_category`, `dim_event_mapping`, `dim_bridge_entrant_athlete`, `dim_date`

**Facts:** `fact_event_results`, `fact_pool_standings`, `fact_matches`, `fact_ranking_snapshot`, `fact_ranking_points`

**Views:** `vw_athlete_rankings`, `vw_athlete_points`, `vw_athlete_event_results`, `vw_event_results_full`

## Key Design Decisions

- Hybrid star/snowflake schema — `dim_event_category` snowflakes from `dim_event` to avoid duplicating event metadata across classifications
- Surrogate keys generated via `dbt_utils.generate_surrogate_key` throughout
- Fuzzy name matching via Snowflake `EDITDISTANCE` to link athletes and events across disconnected source systems (CSV vs JSON)
- SCD Type 2 on `dim_athlete` to track country and classification changes over a career
- Bridge table pattern to resolve many-to-many between entrants and athletes for pairs/team events

## Running the Project

```bash
dbt deps
dbt build
```