SELECT 
    companyName,
    COUNT(*) AS medicine_count
FROM 
    Medicine
WHERE 
    substanceName = 'ranitidina'
GROUP BY 
    companyName
ORDER BY 
    medicine_count DESC
LIMIT 3;
select * from medicine;