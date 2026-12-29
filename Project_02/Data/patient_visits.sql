-- CREATE DATABASE 
CREATE DATABASE patients_visits;

USE patients_visits;

-- SHOW TABLE
SELECT * FROM patient_visits;

-- 1. Total visists
SELECT 
   count(*) Total_visits
FROM patient_visits;

-- 2. Total Patients
SELECT 
   COUNT(DISTINCT patient_id) as total_patients
FROM patient_visits;

-- 3 Youngest Patients and oldest patients
SELECT min(patient_age) AS Youngest_patients,
       max(patient_age) AS Oldest_patients
FROM patient_visits;

-- 4. Gender distribution by visits.
SELECT 
    patient_sex AS Gender,
     count(*) AS No_of_visits
FROM patient_visits
GROUP BY patient_sex
ORDER BY No_of_visits DESC;

-- 5. Age distribution by visits
SELECT 
    CASE 
      WHEN patient_age BETWEEN 0 AND 18 THEN "0-18"
      WHEN patient_age BETWEEN 19 AND 40 THEN "18-40"
      WHEN patient_age BETWEEN 41 AND 64 THEN "41-64"
      ELSE "65+"
      END AS age_group,
      COUNT(*) As no_of_visits
FROM patient_visits
GROUP BY age_group
ORDER BY age_group;

-- 6. Top 10 diagnosis.
SELECT 
    icd_code,
     COUNT(*) As diagnosis_count
FROM patient_visits
GROUP BY  icd_code
ORDER BY diagnosis_count DESC
LIMIT 10;     

-- 7. Top diagnosis by age group
SELECT age_group,
       icd_code,diagonsis_count
FROM (
SELECT 
    CASE 
      WHEN patient_age BETWEEN 0 AND 18 THEN "0-18"
      WHEN patient_age BETWEEN 19 AND 40 THEN "18-40"
      WHEN patient_age BETWEEN 41 AND 64 THEN "41-64"
      ELSE "65+"
      END AS age_group,
	   icd_code,
      COUNT(*) As diagonsis_count,
      row_number() OVER(PARTITION BY 
										  CASE 
					  WHEN patient_age BETWEEN 0 AND 18 THEN "0-18"
					  WHEN patient_age BETWEEN 19 AND 40 THEN "18-40"
					  WHEN patient_age BETWEEN 41 AND 64 THEN "41-64"
					  ELSE "65+"
					  END  ORDER BY COUNT(*) DESC) AS rn
		FROM patient_visits
		GROUP BY age_group, icd_code
		ORDER BY age_group ) AS ranked
WHERE rn =1;
-- 8. Top diagnosis by gender
SELECT Gender, icd_code, diagnosis_count
FROM (
SELECT 
    patient_sex AS Gender,
    icd_code,
     count(*) AS diagnosis_count,
     ROW_NUMBER() OVER(PARTITION BY patient_sex ORDER BY COUNT(*) DESc) AS rn
		FROM patient_visits
		GROUP BY Gender, icd_code) AS ranked
WHERE rn =1;

-- 10. Top 10 cpt_code. 
SELECT cpt_code,
       COUNT(*) AS diagnosis_count
FROM patient_visits
GROUP BY cpt_code
ORDER BY diagnosis_count DESC
LIMIT  10;