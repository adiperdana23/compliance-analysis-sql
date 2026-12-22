-- Question 1: Which commodity had the most violations in 2025?
-- Only commodities with at least 10 inspections.
SELECT
  commodity,
  COUNT(*) AS inspections,
  COUNTIF(violation != 'Tidak ada pelanggaran') AS violations,
  ROUND(100 * COUNTIF(violation != 'Tidak ada pelanggaran') / COUNT(*), 1) AS violation_rate_pct
FROM `postborder.postborder_project.inspections_2025`
GROUP BY commodity
HAVING COUNT(*) >= 10   -- the rule is about groups, so HAVING, not WHERE
ORDER BY violations DESC, commodity;
