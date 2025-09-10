SELECT 
    a.city, 
    COUNT(per.personID) AS total_registered_people,
    SUM(CASE WHEN pa.patientID IS NOT NULL THEN 1 ELSE 0 END) AS total_patients,
    (SUM(CASE WHEN pa.patientID IS NOT NULL THEN 1 ELSE 0 END) * 100.0 / COUNT(per.personID)) AS patient_percentage
FROM 
    Person per
JOIN 
    Address a ON per.addressID = a.addressID
LEFT JOIN 
    Patient pa ON per.personID = pa.patientID
GROUP BY 
    a.city
HAVING 
    COUNT(per.personID) >= 10
ORDER BY 
    patient_percentage DESC;
