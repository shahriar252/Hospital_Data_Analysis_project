create database hospital_project;
use hospital_project;

create table hospital(
hospital_name varchar(200),
location varchar(50),
department varchar(50),
doctors_count int,
patients_count int,
admission_date varchar(50),
discharge_date varchar(50),
medical_expenses numeric(10,2)
);

drop table hospital;

select * from hospital;

-- analysis from data to retrive meaningfull info 

-- Q1. Total Number of Patients

select  sum(patients_count) as Total_number_of_patient
from hospital;


-- Q2. Average Number of  Doctors per Hospital

SELECT 
    hospital_name,
    AVG(doctors_count) AS avg_doctors_per_hospital
FROM
    hospital
GROUP BY hospital_name;


-- Q3. Top 3 Departments with the Highest Number of Patients


SELECT 
    department, SUM(patients_count) AS total_patients
FROM
    hospital
GROUP BY department
ORDER BY total_patients DESC
LIMIT 3;


-- Q4. Hospital with the Maximum Medical Expenses

SELECT 
    hospital_name, medical_expenses
FROM
    hospital
ORDER BY medical_expenses DESC
LIMIT 1;


-- Q5. Daily Average Medical Expenses (per hospital)

SELECT 
    hospital_name,
    AVG(medical_expenses / DATEDIFF(IFNULL(discharge_date, CURDATE()),
            admission_date)) AS daily_avg_expense
FROM
    hospital
GROUP BY hospital_name;


-- Q6. patient Longest Hospital Stay

SELECT 
    hospital_name,
    department,
    DATEDIFF(discharge_date, admission_date) AS stay_days
FROM
    hospital
ORDER BY stay_days DESC
LIMIT 1;


-- 7. Total Patients Treated Per City

SELECT 
    location, SUM(patients_count) AS total_patients
FROM
    hospital
GROUP BY location
ORDER BY total_patients DESC;

-- 8. Average Length of Stay Per Department

SELECT 
    department,
    AVG(DATEDIFF(discharge_date, admission_date)) AS avg_stay_days
FROM
    hospital
GROUP BY department;


-- 9. Department with the Lowest Number of Patients

SELECT 
    department, SUM(patients_count) AS total_patients
FROM
    hospital
GROUP BY department
ORDER BY total_patients ASC
LIMIT 1;


-- 10. Monthly Medical Expenses Report

SELECT 
    DATE_FORMAT(admission_date, '%Y-%m') AS month,
    SUM(medical_expenses) AS total_expenses
FROM
    hospital
GROUP BY month
ORDER BY month;

