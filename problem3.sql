WITH DiseaseCounts AS (
    SELECT 
        a.state, 
        d.diseaseName, 
        COUNT(t.treatmentID) AS disease_count,
        RANK() OVER (PARTITION BY a.state ORDER BY COUNT(t.treatmentID) DESC) AS most_rank,
        RANK() OVER (PARTITION BY a.state ORDER BY COUNT(t.treatmentID) ASC) AS least_rank
    FROM 
        Treatment t
    JOIN 
        Disease d ON t.diseaseID = d.diseaseID
    JOIN 
        Patient pa ON t.patientID = pa.patientID
    JOIN 
        Person per ON pa.patientID = per.personID
    JOIN 
        Address a ON per.addressID = a.addressID
    WHERE 
        YEAR(t.date) = 2022
    GROUP BY 
        a.state, d.diseaseName
)
SELECT 
    state, 
    MAX(CASE WHEN most_rank = 1 THEN diseaseName END) AS most_treated_disease,
    MAX(CASE WHEN least_rank = 1 THEN diseaseName END) AS least_treated_disease
FROM 
    DiseaseCounts
GROUP BY 
    state;
