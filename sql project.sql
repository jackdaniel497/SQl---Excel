create database Milestone_project;
use Milestone_project ;
select * from dataset;



SELECT Industry, Gender,AVG(`Annual Salary`) as Average_Salary
FROM dataset
GROUP BY Industry, Gender;

SELECT `Job Title`,SUM(`Annual Salary` + `Additional Monetary Compensation`) as Total_Compensation
FROM dataset
GROUP BY `Job Title`
ORDER BY Total_Compensation DESC;


select `Highest Level of Education Completed` as Education ,avg(`Annual Salary`)as Average_salary,min(`Annual Salary`) as Min_salary,max(`Annual Salary`) as Max_salary
from dataset
GROUP BY `Highest Level of Education Completed`;




SELECT d1.Country, d1.`Job Title`, d1.`Annual Salary`
FROM dataset d1
JOIN (
    SELECT Country, MAX(`Annual Salary`) AS MaxSalary
    FROM dataset
    GROUP BY Country
) d2 ON d1.Country = d2.Country AND d1.`Annual Salary` = d2.MaxSalary;


SELECT
  City,
  Industry,
  AVG(`Annual Salary`) AS Average_Salary
FROM
  dataset
GROUP BY
  City,
  Industry
ORDER BY
  Industry,
  City;
  
  
  SELECT
  Gender,
  COUNT(CASE WHEN `Additional Monetary Compensation` > 0 THEN 1 END) * 100.0 / COUNT(*) AS Percentage_with_Additional_Compensation
FROM
  dataset
GROUP BY
  Gender;


SELECT
  `Job Title`,
  `Experience_field`,
  SUM(`Annual Salary` + `Additional Monetary Compensation`) AS Total_Compensation
FROM
  dataset
GROUP BY
  `Job Title`,
  `Experience_field`
ORDER BY
  `Job Title`,
  `Experience_field`;


SELECT
  Industry,
  Gender,
  `Highest Level of Education Completed`,
  AVG(`Annual Salary`) AS Average_Salary
FROM
  dataset
GROUP BY
  Industry,
  Gender,
  `Highest Level of Education Completed`
ORDER BY
  Industry,
  Gender,
  `Highest Level of Education Completed`;


