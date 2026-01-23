CREATE OR REPLACE TABLE fertility.wish.birthcount AS

SELECT
  Year AS year,
  '8th_grade_or_less' AS education,
  age,
  birth_count AS birth_count
FROM fertility.wish.8th_grade_or_less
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
  'some_high_school' AS education,
  age,
  birth_count AS birth_count
FROM fertility.wish.some_high_school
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
  'some_college' AS education,
  age,
  birth_count AS birth_count
FROM fertility.wish.some_college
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
  '45+ yrs',      `45+ yrs`,
  'Missing',      `Missing`
) s AS age, birth_count

UNION ALL

SELECT
  Year AS year,
  'college_graduate' AS education,
  age,
  birth_count AS birth_count
FROM fertility.wish.college_graduate
LATERAL VIEW STACK(
  10,
  'Under 15 yrs', NULL,
  '15-17 yrs',    NULL,
  '18-19 yrs',    NULL,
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
  'post_graduate' AS education,
  age,
  birth_count AS birth_count
FROM fertility.wish.post_graduate
LATERAL VIEW STACK(
  10,
  'Under 15 yrs', NULL,
  '15-17 yrs',    NULL,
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
  '_missing' AS education,
  age,
  birth_count AS birth_count
FROM fertility.wish._missing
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
  'high_school_graduate_ged' AS education,
  age,
  birth_count AS birth_count
FROM fertility.wish.high_school_graduate_ged_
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

;
