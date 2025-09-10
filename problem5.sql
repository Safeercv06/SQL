SELECT 
    m.companyName, 
    COUNT(m.medicineID) AS ranitidine_usage_count
FROM 
    Medicine m
WHERE 
    m.substanceName LIKE '%ranitidine%'
GROUP BY 
    m.companyName
ORDER BY 
    ranitidine_usage_count DESC
LIMIT 3;
