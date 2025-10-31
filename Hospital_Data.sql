CREATE DATABASE city;
USE city;

DROP TABLE IF EXISTS hospital_data;

CREATE TABLE hospital_data (
  Hospital_name varchar(50) DEFAULT NULL,
  Location varchar(100) DEFAULT NULL,
  Department varchar(50) DEFAULT NULL,
  Doctors_Count int DEFAULT NULL,
  Patients_Count int DEFAULT NULL,
  Admission_Date text,
  Discharge_Date text,
  Medical_Expenses double DEFAULT NULL
);


SET SQL_SAFE_UPDATES=0;

UPDATE hospital_data
SET Admission_Date = STR_TO_DATE(Admission_Date, '%d-%m-%Y'),
    Discharge_Date = STR_TO_DATE(Discharge_Date, '%d-%m-%Y');

ALTER TABLE hospital_data 
MODIFY COLUMN Admission_Date DATE,
MODIFY COLUMN Discharge_Date DATE;

SELECT SUM(Patients_Count) AS Total_Patients
FROM hospital_data;

SELECT Hospital_name, AVG(Doctors_Count) AS Avg_Doctors
FROM hospital_data
GROUP BY Hospital_name;

SELECT Department, SUM(Patients_Count)
FROM Hospital_data
GROUP BY Department
ORDER BY SUM(Patients_Count) DESC
LIMIT 3;

SELECT Hospital_name, SUM(Medical_Expenses) AS Total_Expenses
FROM hospital_data
GROUP BY Hospital_name
ORDER BY Total_Expenses DESC
LIMIT 1;

SELECT Hospital_name,
SUM(Medical_Expenses) / COUNT(DISTINCT Admission_Date) AS Daily_Avg_Expenses
FROM hospital_data
GROUP BY Hospital_name;

SELECT Hospital_name,
DATEDIFF(Discharge_Date, Admission_Date) AS Stay_Duration
FROM hospital_data
ORDER BY Stay_Duration DESC
LIMIT 1;

SELECT Location,
SUM(Patients_Count) AS Total_Patients
FROM hospital_data
GROUP BY Location;

SELECT Department,
AVG(DATEDIFF(Discharge_Date, Admission_Date)) AS Avg_Length_of_Stay
FROM hospital_data
GROUP BY Department;

SELECT Department, SUM(Patients_Count) AS Total_Patients
FROM hospital_data
GROUP BY Department
ORDER BY Total_Patients ASC
LIMIT 1;

SELECT DATE_FORMAT(Admission_Date, '%Y-%m') AS Month,
SUM(Medical_Expenses) AS Total_Expenses
FROM hospital_data
GROUP BY Month
ORDER BY Month;





select * from hospital_data;

SELECT Hospital_name,
DATE_FORMAT(Admission_Date, '%Y-%m') AS Month,
SUM(Medical_Expenses) AS Total_Expenses
FROM hospital_data
GROUP BY Hospital_name, Month
ORDER BY Hospital_name, Month;

SELECT Hospital_name, 
Department, 
DATEDIFF(Discharge_Date, Admission_Date) AS Stay_Duration
FROM hospital_data
ORDER BY Stay_Duration DESC
LIMIT 1;



