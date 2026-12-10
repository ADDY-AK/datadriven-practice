SELECT DISTINCT
    svc_name,
    CASE 
        WHEN LOWER(svc_name) LIKE '%api%' THEN 'api_service'
        WHEN LOWER(svc_name) LIKE '%cache%' 
          OR LOWER(svc_name) LIKE '%redis%' THEN 'cache_service'
        WHEN LOWER(svc_name) LIKE '%db%' 
          OR LOWER(svc_name) LIKE '%postgres%' THEN 'database'
        ELSE 'other'
    END AS category
FROM 
    svc_health
ORDER BY 
    svc_name ASC
LIMIT 10;
