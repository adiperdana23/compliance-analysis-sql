-- A WRONG query, kept on purpose to show the mistake.
-- The top counts inspections, but the bottom counts companies.
-- A company inspected twice adds 2 on top but only 1 below, so the rate is too high.
SELECT
  commodity,
  COUNT(DISTINCT company_name) AS companies,
  COUNTIF(violation != 'Tidak ada pelanggaran') AS violations,
  ROUND(100 * COUNTIF(violation != 'Tidak ada pelanggaran')
        / COUNT(DISTINCT company_name), 1) AS violation_rate_pct   -- WRONG
FROM `postborder.postborder_project.inspections_2025`
GROUP BY commodity
HAVING COUNT(*) >= 10
ORDER BY violation_rate_pct DESC;
-- Fix: divide by COUNT(*) instead (see q1_violations_by_commodity.sql).
