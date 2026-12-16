-- Medical-Device Quality Analytics: SQL analysis queries
-- Database: database/quality.db, table: inspections (2,000 synthetic records)
-- Built from data/processed/inspections_clean.csv in notebooks/03_sql_analysis.ipynb

-- 1. Overall summary: part count and diameter statistics
SELECT COUNT(*) AS total_parts,
       ROUND(AVG(diameter_mm), 4) AS avg_diameter,
       MIN(diameter_mm) AS min_diameter,
       MAX(diameter_mm) AS max_diameter
FROM inspections;

-- 2. Oversized parts (above the 4.55 mm upper spec limit), largest first
SELECT record_id, machine_id, diameter_mm
FROM inspections
WHERE diameter_mm > 4.55
ORDER BY diameter_mm DESC;

-- 3. Failure rate by machine
SELECT machine_id,
       COUNT(*) AS parts,
       SUM(CASE WHEN result = 'Fail' THEN 1 ELSE 0 END) AS failures,
       ROUND(100.0 * SUM(CASE WHEN result = 'Fail' THEN 1 ELSE 0 END) / COUNT(*), 2) AS fail_rate_pct
FROM inspections
GROUP BY machine_id
ORDER BY fail_rate_pct DESC;

-- 4. Failure rate by shift
SELECT shift,
       COUNT(*) AS parts,
       SUM(CASE WHEN result = 'Fail' THEN 1 ELSE 0 END) AS failures,
       ROUND(100.0 * SUM(CASE WHEN result = 'Fail' THEN 1 ELSE 0 END) / COUNT(*), 2) AS fail_rate_pct
FROM inspections
GROUP BY shift
ORDER BY fail_rate_pct DESC;

-- 5. Failure rate by supplier
SELECT supplier,
       COUNT(*) AS parts,
       SUM(CASE WHEN result = 'Fail' THEN 1 ELSE 0 END) AS failures,
       ROUND(100.0 * SUM(CASE WHEN result = 'Fail' THEN 1 ELSE 0 END) / COUNT(*), 2) AS fail_rate_pct
FROM inspections
GROUP BY supplier
ORDER BY fail_rate_pct DESC;

-- 6. Machines with a failure rate above 5% (HAVING filters groups after GROUP BY)
SELECT machine_id,
       COUNT(*) AS parts,
       ROUND(100.0 * SUM(CASE WHEN result = 'Fail' THEN 1 ELSE 0 END) / COUNT(*), 2) AS fail_rate_pct
FROM inspections
GROUP BY machine_id
HAVING fail_rate_pct > 5
ORDER BY fail_rate_pct DESC;