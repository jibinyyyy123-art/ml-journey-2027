-- ============================================================
-- DAY 1: SQL FOUNDATIONS (SQLBolt Lessons 1–4)
-- ============================================================
-- GOLDEN CLAUSE ORDER (Always write keywords in this sequence):
--   SELECT    columns (or DISTINCT column)
--   FROM      table_name
--   WHERE     row_filter_conditions
--   ORDER BY  column ASC / DESC
--   LIMIT     count OFFSET skip_count;
--
-- QUICK CHEAT SHEET:
--   *               = all columns
--   =, !=, <, <=, >, >=  = numeric comparisons
--   BETWEEN a AND b = inclusive range (includes both a and b)
--   IN (a, b, c)    = matches any value inside the list
--   AND / OR        = combine multiple WHERE conditions
--   LIKE '%text%'   = '%' matches any number of characters
--   LIKE 'ML_1'     = '_' matches exactly one single character
--   DISTINCT        = removes duplicate values from results
--   ORDER BY col DESC = highest to lowest (ASC = lowest to highest)
--   LIMIT n OFFSET m  = skip m rows, then return the next n rows
-- ============================================================

-- SAMPLE TABLE: ai_jobs
-- +----+---------------------+-----------+------------+----------------+
-- | id | role                | city      | salary_lpa | experience_yrs |
-- +----+---------------------+-----------+------------+----------------+
-- | 1  | Junior ML Engineer  | Bengaluru | 8.5        | 0              |
-- | 2  | Data Analyst        | Kochi     | 5.0        | 0              |
-- | 3  | Applied AI Engineer | Bengaluru | 11.0       | 1              |
-- | 4  | Python Backend Dev  | Chennai   | 7.5        | 1              |
-- | 5  | ML Research Intern  | Hyderabad | 6.0        | 0              |
-- | 6  | GenAI Engineer      | Kochi     | 9.0        | 1              |
-- +----+---------------------+-----------+------------+----------------+


-- ------------------------------------------------------------
-- DRILL 1 (Lesson 1: SELECT specific columns)
-- Goal: Show only role and salary_lpa for all rows.
-- ------------------------------------------------------------
SELECT role, salary_lpa
FROM ai_jobs;


-- ------------------------------------------------------------
-- DRILL 2 (Lesson 2: Filtering numbers with WHERE + AND)
-- Goal: Show all columns for jobs paying at least 7.5 LPA
--       and requiring 0 years of experience.
-- Result: Returns Row 1 (Junior ML Engineer, 8.5 LPA, 0 yrs).
-- ------------------------------------------------------------
SELECT *
FROM ai_jobs
WHERE salary_lpa >= 7.5 AND experience_yrs = 0;


-- ------------------------------------------------------------
-- DRILL 3 (Lesson 3: Text pattern matching with LIKE)
-- Goal: Show all columns for jobs whose role contains 'ML' anywhere.
-- Result: Returns Row 1 (Junior ML Engineer) & Row 5 (ML Research Intern).
-- ------------------------------------------------------------
SELECT *
FROM ai_jobs
WHERE role LIKE '%ML%';


-- ------------------------------------------------------------
-- DRILL 4 (Lesson 4: Removing duplicates & sorting)
-- Goal: List all unique city names sorted alphabetically (A to Z).
-- Result: Bengaluru, Chennai, Hyderabad, Kochi.
-- ------------------------------------------------------------
SELECT DISTINCT city
FROM ai_jobs
ORDER BY city ASC;


-- ------------------------------------------------------------
-- DRILL 5 (Combined Lessons 1–4: Filter + Sort + Limit)
-- Goal: Show role, city, and salary_lpa of the top 2 highest-paying
--       jobs requiring 1 year or less of experience.
-- Result: 1) Applied AI Engineer (11.0 LPA), 2) GenAI Engineer (9.0 LPA).
-- ------------------------------------------------------------
SELECT role, city, salary_lpa
FROM ai_jobs
WHERE experience_yrs <= 1
ORDER BY salary_lpa DESC
LIMIT 2;