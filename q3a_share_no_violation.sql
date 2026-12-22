-- Question 3a: How many inspections found no violation?
SELECT
  COUNT(*) AS inspections,
  COUNTIF(violation = 'Tidak ada pelanggaran') AS no_violation,
  ROUND(100 * COUNTIF(violation = 'Tidak ada pelanggaran') / COUNT(*), 1) AS no_violation_pct
FROM `postborder.postborder_project.inspections_2025`;
