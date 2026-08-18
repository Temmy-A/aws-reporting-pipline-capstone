SELECT
    region,
    COUNT(*) AS customers_added
FROM sales.customers
WHERE created_date >= TRUNC(SYSDATE) - 1
  AND created_date < TRUNC(SYSDATE)
GROUP BY region
ORDER BY region;
