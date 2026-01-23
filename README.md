# Milwaukee Births Dashboard (Databricks)

## Overview
Self-directed dashboard project using Wisconsin DHS WISH birth data to explore how birth counts in Milwaukee change over time and differ across demographic groups.

![Milwaukee Births Dashboard](images/milwaukee-births-dashboard.png)


## Research Question
How have birth counts in Milwaukee changed over time, and how do trends vary by age group, educational attainment, and race/ethnicity?

## Tools
- Databricks (SQL Editor, Delta tables, Dashboard)
- Spark SQL (STACK, UNION ALL)
- Wisconsin DHS WISH birth data

## Data Wrangling (Wide → Long)
The WISH tables are provided in a wide format (age groups as columns).  
To support filtering and visualization, I reshaped them into a long format using `LATERAL VIEW STACK()` and combined categories using `UNION ALL`.

### Example transformation (excerpt)
```sql
SELECT
  Year AS year,
  'white' AS race,
  age,
  birth_count AS birth_count
FROM fertility.race.white
LATERAL VIEW STACK(
  10,
  'Under 15 yrs', `Under 15 yrs`,
  '15-17 yrs',    `15-17 yrs`,
  ...
  'Missing',      `Missing`
) s AS age, birth_count;
