CREATE DATABASE parkinson_db;
USE parkinson_db;

CREATE TABLE parkinson(
subject INT,
age INT,
sex INT,
test_time DECIMAL(6,2),
motor_updrs DECIMAL(6,2),
total_updrs DECIMAL(6,2),
jitter_percent DECIMAL(	10,6),
jitter_Abs DECIMAL(10,6),
jitter_RAP DECIMAL(10,6),
jitter_PPQ5 DECIMAL(10,6),
jitter_DDP DECIMAL(10,6),
Shimmer DECIMAL(10,6),
Shimmer_dB DECIMAL(10,6),
Shimmer_APQ3 DECIMAL(10,6),
Shimmer_APQ5 DECIMAL(10,6),
Shimmer_APQ11 DECIMAL(10,6),
Shimmer_DDA DECIMAL(10,6),
NHR DECIMAL(10,6),
HNR DECIMAL(10,6),
RPDE DECIMAL(10,6),
DFA DECIMAL(10,6),
PPE DECIMAL(10,6)
);
SELECT * FROM parkinson LIMIT 5;

SELECT COUNT(*) 
FROM `parkinsons-telemonitoring-ucirvine`;
RENAME TABLE `parkinsons-telemonitoring-ucirvine`
TO parkinson;

SELECT COUNT(*) FROM parkinsons;

SELECT COUNT(DISTINCT subject) AS Total_Patients
FROM parkinson;

SELECT MIN(age) AS Youngest
FROM parkinson;

SELECT MAX(age) AS Oldest
FROM parkinson;

SELECT ROUND(AVG(age),2) AS Average_Age
FROM parkinson;

SELECT
    sex,
    COUNT(*) AS Number_of_Records
FROM parkinson
GROUP BY sex;

SELECT
    ROUND(AVG(total_updrs),2) AS Avg_Total_UPDRS,
    ROUND(AVG(motor_updrs),2) AS Avg_Motor_UPDRS
FROM parkinson;

SELECT
    subject,
    total_updrs
FROM parkinson
ORDER BY total_updrs DESC
LIMIT 10;

SELECT
    subject,
    age
FROM parkinson
ORDER BY age DESC
LIMIT 10;

SELECT
    ROUND(AVG(jitter_percent),5) AS Avg_Jitter,
    ROUND(AVG(Shimmer),5) AS Avg_Shimmer
FROM parkinson;

SELECT
    subject,
    age,
    total_updrs
FROM parkinson
WHERE age > 70;

SELECT
    subject,
    total_updrs
FROM parkinson
WHERE total_updrs > 30
ORDER BY total_updrs DESC;

SELECT
    subject,
    COUNT(*) AS Number_of_Recordings
FROM parkinson
GROUP BY subject
ORDER BY Number_of_Recordings DESC;

SELECT
    sex,
    ROUND(AVG(total_updrs),2) AS Average_Severity
FROM parkinson
GROUP BY sex;

CREATE VIEW Severe_Patients AS
SELECT
    subject,
    age,
    total_updrs
FROM parkinson
WHERE total_updrs > 30;

SELECT *
FROM Severe_Patients;

WITH AvgSeverity AS (
    SELECT AVG(total_updrs) AS AvgScore
    FROM parkinson
)
SELECT
    subject,
    total_updrs
FROM parkinson, AvgSeverity
WHERE total_updrs > AvgScore;

SELECT
    subject,
    total_updrs,
    RANK() OVER (ORDER BY total_updrs DESC) AS Severity_Rank
FROM parkinson;

SELECT
    subject,
    total_updrs,
    CASE
        WHEN total_updrs < 20 THEN 'Mild'
        WHEN total_updrs BETWEEN 20 AND 35 THEN 'Moderate'
        ELSE 'Severe'
    END AS Disease_Level
FROM parkinson;
