-- Question 2: Which type of flag gives the most false alarms?
-- False alarm = a flagged inspection that found no violation.
SELECT
  suspected_violation,
  COUNT(*) AS inspections,
  COUNTIF(violation = 'Tidak ada pelanggaran') AS false_alarms,
  ROUND(100 * COUNTIF(violation = 'Tidak ada pelanggaran') / COUNT(*), 1) AS false_alarm_rate_pct
FROM `postborder.postborder_project.inspections_2025`
GROUP BY suspected_violation
HAVING COUNT(*) >= 10
ORDER BY false_alarm_rate_pct DESC;
