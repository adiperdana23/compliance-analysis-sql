-- Question 3b: Why did those inspections find no violation?
SELECT
  final_sanction,
  COUNT(*) AS visits
FROM `postborder.postborder_project.inspections_2025`
WHERE violation = 'Tidak ada pelanggaran'   -- keep only no-violation rows before grouping
GROUP BY final_sanction
ORDER BY visits DESC;
