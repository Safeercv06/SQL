SELECT 
    ph.pharmacyID,
    ph.pharmacyName,
    SUM(ct.Quantity) AS total_quantity,
    SUM(CASE 
            WHEN m.hospitalExclusive = 'S' THEN ct.Quantity 
            ELSE 0 
        END) AS hospital_exclusive_quantity,
    ROUND(
        100 * SUM(CASE 
                     WHEN m.hospitalExclusive = 'S' THEN ct.Quantity 
                     ELSE 0 
                 END) / SUM(ct.Quantity), 
        2
    ) AS percentage_hospital_exclusive
FROM 
    Prescription pr
JOIN 
    Contain ct ON pr.prescriptionID = ct.prescriptionID
JOIN 
    Medicine m ON ct.medicineID = m.medicineID
JOIN 
    Pharmacy ph ON pr.pharmacyID = ph.pharmacyID
JOIN 
    Treatment t ON pr.treatmentID = t.treatmentID
WHERE 
    YEAR(t.date) = 2022
GROUP BY 
    ph.pharmacyID, ph.pharmacyName
ORDER BY 
    percentage_hospital_exclusive DESC;
