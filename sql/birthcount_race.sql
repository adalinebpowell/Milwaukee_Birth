CREATE OR REPLACE TABLE fertility.race.birthcount_race AS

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
  '18-19 yrs',    `18-19 yrs`,
  '20-24 yrs',    `20-24 yrs`,
  '25-29 yrs',    `25-29 yrs`,
  '30-34 yrs',    `30-34 yrs`,
  '35-39 yrs',    `35-39 yrs`,
  '40-44 yrs',    `40-44 yrs`,
  '45+ yrs',      `45+ yrs`,
  'Missing',      `Missing`
) s AS age, birth_count

UNION ALL

SELECT
  Year AS year,
  'black' AS race,
  age,
  birth_count AS birth_count
FROM fertility.race.black_aa
LATERAL VIEW STACK(
  10,
  'Under 15 yrs', `Under 15 yrs`,
  '15-17 yrs',    `15-17 yrs`,
  '18-19 yrs',    `18-19 yrs`,
  '20-24 yrs',    `20-24 yrs`,
  '25-29 yrs',    `25-29 yrs`,
  '30-34 yrs',    `30-34 yrs`,
  '35-39 yrs',    `35-39 yrs`,
  '40-44 yrs',    `40-44 yrs`,
  '45+ yrs',      `45+ yrs`,
  'Missing',      `Missing`
) s AS age, birth_count

UNION ALL


SELECT
  Year AS year,
  'Two or More' AS race,
  age,
  birth_count AS birth_count
FROM fertility.race.two
LATERAL VIEW STACK(
  10,
  'Under 15 yrs', `Under 15 yrs`,
  '15-17 yrs',    `15-17 yrs`,
  '18-19 yrs',    `18-19 yrs`,
  '20-24 yrs',    `20-24 yrs`,
  '25-29 yrs',    `25-29 yrs`,
  '30-34 yrs',    `30-34 yrs`,
  '35-39 yrs',    `35-39 yrs`,
  '40-44 yrs',    `40-44 yrs`,
  '45+ yrs',      `45+ yrs`,
  'Missing',      NULL
) s AS age, birth_count

UNION ALL


SELECT
  Year AS year,
  'Other' AS race,
  age,
  birth_count AS birth_count
FROM fertility.race.other
LATERAL VIEW STACK(
  10,
  'Under 15 yrs', `Under 15 yrs`,
  '15-17 yrs',    `15-17 yrs`,
  '18-19 yrs',    `18-19 yrs`,
  '20-24 yrs',    `20-24 yrs`,
  '25-29 yrs',    `25-29 yrs`,
  '30-34 yrs',    `30-34 yrs`,
  '35-39 yrs',    `35-39 yrs`,
  '40-44 yrs',    `40-44 yrs`,
  '45+ yrs',      `45+ yrs`,
  'Missing',      NULL
) s AS age, birth_count

UNION ALL


SELECT
  Year AS year,
  'Hispanic' AS race,
  age,
  birth_count AS birth_count
FROM fertility.race.hispanic
LATERAL VIEW STACK(
  10,
  'Under 15 yrs', `Under 15 yrs`,
  '15-17 yrs',    `15-17 yrs`,
  '18-19 yrs',    `18-19 yrs`,
  '20-24 yrs',    `20-24 yrs`,
  '25-29 yrs',    `25-29 yrs`,
  '30-34 yrs',    `30-34 yrs`,
  '35-39 yrs',    `35-39 yrs`,
  '40-44 yrs',    `40-44 yrs`,
  '45+ yrs',      `45+ yrs`,
  'Missing',      `Missing`
) s AS age, birth_count

UNION ALL


SELECT
  Year AS year,
  'Laotian/Hmong' AS race,
  age,
  birth_count AS birth_count
FROM fertility.race.laotian_hmong
LATERAL VIEW STACK(
  10,
  'Under 15 yrs', `Under 15 yrs`,
  '15-17 yrs',    `15-17 yrs`,
  '18-19 yrs',    `18-19 yrs`,
  '20-24 yrs',    `20-24 yrs`,
  '25-29 yrs',    `25-29 yrs`,
  '30-34 yrs',    `30-34 yrs`,
  '35-39 yrs',    `35-39 yrs`,
  '40-44 yrs',    `40-44 yrs`,
  '45+ yrs',      `45+ yrs`,
  'Missing',      NULL
) s AS age, birth_count

UNION ALL


SELECT
  Year AS year,
  'American Indian/Alaska Native' AS race,
  age,
  birth_count AS birth_count
FROM fertility.race.american_indian_alaska_native
LATERAL VIEW STACK(
  10,
  'Under 15 yrs', `Under 15 yrs`,
  '15-17 yrs',    `15-17 yrs`,
  '18-19 yrs',    `18-19 yrs`,
  '20-24 yrs',    `20-24 yrs`,
  '25-29 yrs',    `25-29 yrs`,
  '30-34 yrs',    `30-34 yrs`,
  '35-39 yrs',    `35-39 yrs`,
  '40-44 yrs',    `40-44 yrs`,
  '45+ yrs',      NULL,
  'Missing',      `Missing`
) s AS age, birth_count

UNION ALL


SELECT
  Year AS year,
  'Missing' AS race,
  age,
  birth_count AS birth_count
FROM fertility.race.missing_race
LATERAL VIEW STACK(
  10,
  'Under 15 yrs', NULL,
  '15-17 yrs',    `15-17 yrs`,
  '18-19 yrs',    `18-19 yrs`,
  '20-24 yrs',    `20-24 yrs`,
  '25-29 yrs',    `25-29 yrs`,
  '30-34 yrs',    `30-34 yrs`,
  '35-39 yrs',    `35-39 yrs`,
  '40-44 yrs',    `40-44 yrs`,
  '45+ yrs',      NULL,
  'Missing',      `Missing`
) s AS age, birth_count

;
