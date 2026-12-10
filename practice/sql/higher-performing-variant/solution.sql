SELECT
  variant,
  ROUND(AVG(value),  2) AS avg_value
FROM ab_results
GROUP BY BINARY variant
ORDER BY avg_value DESC
LIMIT 1 ;
