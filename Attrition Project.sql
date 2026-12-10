create database if not exists hr_analtic;
use  hr_analtic;
show tables;
select * from cleaned_dataset;


select * from cleaned_dataset
where department="sales" and age>=50;

#3. Attrition count by department
select department,count(*),SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS Employees_Left
from  cleaned_dataset
group by department;

#4. Calculate Attrition Rate by Department
SELECT
    Department,
    COUNT(*) AS Total_Employees,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS Attrition_Count,
    ROUND(
        SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*),
        2
    ) AS Attrition_Rate
FROM cleaned_dataset
Group BY Department
ORDER BY Attrition_Rate DESC;

#5. Average Salary by Job Role
select avg(monthlyincome) as average_salary,jobrole
from cleaned_dataset
group by jobrole
order by average_salary desc;

#6. Employee Distribution by Gender
select gender,count(*) as employeecount
from cleaned_dataset
group by gender
order by employeecount desc; 	

#7. Years of Experience vs Attrition
select department,totalworkingyears as employee,count(*) as totalworkingyears,
SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS Employees_Left
from cleaned_dataset
group by totalworkingyears,department;

#9. Use HAVING to find departments with more than 10 employees leaving
select department,SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS Employees_Left
from cleaned_dataset
group by department
having Employees_left>10
order by Employees_left desc;

#10. Find employees earning above average salary
select employeenumber,jobrole,monthlyincome
from cleaned_dataset
where monthlyincome>(select avg(monthlyincome) from cleaned_dataset)
order by monthlyincome desc;

#11. Attrition by Job Role
select count(*) as tota_lemployees,jobrole,sum(case when attrition="yes" then 1 else 0 end) as employee_left
from cleaned_dataset
group by jobrole
order by employee_left desc;

#12.Attrition by Gender
SELECT
    Gender,
    COUNT(*) AS Total_Employees,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS Employees_Left,
    ROUND(
        SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*),
        2
    ) AS Attrition_Rate
FROM cleaned_dataset
GROUP BY Gender;


