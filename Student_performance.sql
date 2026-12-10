create database if not exists student_performance;
use student_performance;
show tables;

#show the table
select * from cleaned_student_performance;

#calculate the total_student
select count(*) as total_student from cleaned_student_performance;

select gen from  cleaned_student_performance;

#each score average
SELECT
    COUNT(*) AS total_rows,
    AVG(`math score`) AS math_avg,
    AVG(`reading score`) AS reading_avg,
    AVG(`writing score`) AS writing_avg,
    SUM(`math score`) AS math_total,
    SUM(`reading score`) AS reading_total,
    SUM(`writing score`) AS writing_total
FROM cleaned_student_performance;

#highest and lowest in each subject
SELECT MAX(`math score`), Min(`math score`),MAX(`reading score`), Min(`reading score`), MAX(`writing score`), Min(`writing score`)
FROM cleaned_student_performance;

# How many male and female students are there?
select gen,count(*) as total_gender
from cleaned_student_performance
group by gen;

#Which gender performs better in mathematics, reading and writing?
SELECT
   coalesce(nullif(trim(gen),''), 'others') as gen ,
    ROUND(AVG(`math score`), 2) AS avg_math,
    ROUND(AVG(`reading score`), 2) AS avg_reading,
    ROUND(AVG(`writing score`), 2) AS avg_writing
FROM cleaned_student_performance
GROUP BY  coalesce(nullif(trim(gen),''), 'others') ;

#Does completing the test preparation course relate to better academic performance?
select sum(`math score`),sum(`reading score`),sum(`writing score`),`test preparation course` from cleaned_student_performance 
where `test preparation course` ='completed';
select sum(`math score`),sum(`reading score`),sum(`writing score`),`test preparation course` from cleaned_student_performance 
where `test preparation course` ='none';
SELECT
    `test preparation course`,
    COUNT(*) AS total_students,
    ROUND(AVG(`math score`), 2) AS avg_math,
    ROUND(AVG(`reading score`), 2) AS avg_reading,
    ROUND(AVG(`writing score`), 2) AS avg_writing
FROM cleaned_student_performance
GROUP BY `test preparation course`;

#Does lunch type have any relationship with student performance?
select coalesce(nullif(trim(lun),''), 'others') as lun , count(*) as Total_values
from cleaned_student_performance
group by lun;

#Does parental education relate to students' academic performance?
select `parental level of education`
from cleaned_student_performance;

SELECT
    `parental level of education`,
    ROUND(AVG(`math score`), 2) AS avg_math,
    ROUND(AVG(`reading score`), 2) AS avg_reading,
    ROUND(AVG(`writing score`), 2) AS avg_writing
FROM cleaned_student_performance
GROUP BY `parental level of education`
ORDER BY avg_math DESC;

SELECT
    `parental level of education`,
	sum(`math score`) AS math,
    sum(`reading score`) AS reading,
    sum(`writing score`) AS writing
FROM cleaned_student_performance
GROUP BY `parental level of education`
limit 10;

#Which parental education category has the highest average overall score?
select max(`parental level of education`)
FROM cleaned_student_performance 
group by `parental level of education`;

SELECT
    `parental level of education`,
    ROUND(
        AVG(
            (`math score` + `reading score` + `writing score`) / 3
        ), 2
    ) AS overall_average
FROM cleaned_student_performance
GROUP BY `parental level of education`
ORDER BY overall_average DESC;

#Who are the top 10 students based on their overall average score?
select gen,`race/ethnicity`,`math score`,`reading score`,`writing score`,
round(
(`math score`+`reading score`+`writing score`)/3,2
)
as overall_average
FRoM cleaned_student_performance
order by overall_average desc
limit 10;

#How many students scored above 80 in all three subjects?
select count(*) as high_values
FRoM cleaned_student_performance
where `math score`>80  and `reading score`>80 and `writing score`>80;

# Which race/ethnicity group has the highest average overall score?

SELECT
    `race/ethnicity`,
    ROUND(
        AVG(
            (`math score` + `reading score` + `writing score`) / 3
        ), 2
    ) AS overall_average
FRoM cleaned_student_performance 
GROUP BY `race/ethnicity`
ORDER BY overall_average DESC;

