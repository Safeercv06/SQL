SELECT 
    a.state,
    COUNT(t.treatmentID) AS total_treatments,
    SUM(CASE WHEN t.claimID IS NULL THEN 1 ELSE 0 END) AS no_insurance_treatments,
    (SUM(CASE WHEN t.claimID IS NULL THEN 1 ELSE 0 END) * 100.0 / COUNT(t.treatmentID)) AS percentage_without_insurance
FROM 
    Treatment t
JOIN 
    Patient pa ON t.patientID = pa.patientID
JOIN 
    Person per ON pa.patientID = per.personID
JOIN 
    Address a ON per.addressID = a.addressID
WHERE 
    YEAR(t.date) = 2022
GROUP BY 
    a.state
ORDER BY 
    percentage_without_insurance DESC;
