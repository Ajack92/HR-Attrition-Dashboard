select *
from HR_Data_1

-- KPI 1: Total Employees, Active vs Ex-Employees (Card Visual)

select count(*) as Total_employees,
sum(case when Attrition ='No' Then 1 else 0 end) as Acitive_employees,
sum(case when Attrition ='Yes' Then 1 else 0 end) as Ex_employees
from HR_Data_1

-- KPI 2: Overall Attrition Rate % (Card Visual)

select 
round(sum(case when Attrition ='Yes' Then 1 else 0 end)*100.0/Count(*),2) as Attrition_P
from HR_Data_1


-- KPI 3: Average Age of Employees (Card Visual)

select avg(Age) as avg_age
from HR_Data_1;

-- KPI 4: Attrition Count by Department (Bar Chart)

select Department,
Count(*) as Total_Employees,
SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS attrition_count,
round(sum(case when Attrition ='Yes' Then 1 else 0 end)*100.0/Count(*),2) as Attrition_P
from HR_Data_1
group by Department

-- KPI 5: Attrition by Job Role (Bar / Table Visual)

select Job_Role,
Count(*) as Total_Employees,
SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS attrition_count,
round(sum(case when Attrition ='Yes' Then 1 else 0 end)*100.0/Count(*),2) as Attrition_P
from HR_Data_1
group by Job_Role

-- KPI 6: Attrition by Age Band (Donut / Bar Chart)

select CF_age_band,
Count(*) as Total_Employees,
SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS attrition_count,
round(sum(case when Attrition ='Yes' Then 1 else 0 end)*100.0/Count(*),2) as Attrition_P
from HR_Data_1
group by CF_age_band

-- KPI 7: Attrition by Gender (Donut Chart)


select Gender,
Count(*) as Total_Employees,
SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS attrition_count,
round(sum(case when Attrition ='Yes' Then 1 else 0 end)*100.0/Count(*),2) as Attrition_P
from HR_Data_1
group by Gender

-- KPI 8: Attrition by Marital Status

select Marital_Status,
Count(*) as Total_Employees,
SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS attrition_count,
round(sum(case when Attrition ='Yes' Then 1 else 0 end)*100.0/Count(*),2) as Attrition_P
from HR_Data_1
group by Marital_Status

-- KPI 9: Impact of Overtime on Attrition
 
select Over_Time,
Count(*) as Total_Employees,
SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS attrition_count,
round(sum(case when Attrition ='Yes' Then 1 else 0 end)*100.0/Count(*),2) as Attrition_P
from HR_Data_1
group by Over_Time

---- KPI 10: Attrition by Business Travel

select Business_Travel,
Count(*) as Total_Employees,
SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS attrition_count,
round(sum(case when Attrition ='Yes' Then 1 else 0 end)*100.0/Count(*),2) as Attrition_P
from HR_Data_1
group by Business_Travel

-- KPI 11: Average Monthly Income — Attrition vs Active

select Attrition,
AVG(Monthly_Income) as Avg_Monthly_income,
AVG(Age) as Avg_Age,
AVG(Years_At_Company) AS avg_years_at_company
from HR_Data_1
group by Attrition

-- KPI 12: Attrition by Job Satisfaction Score

select Job_Satisfaction,
Count(*) as Total_Employees,
SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS attrition_count,
round(sum(case when Attrition ='Yes' Then 1 else 0 end)*100.0/Count(*),2) as Attrition_P
from HR_Data_1
group by Job_Satisfaction
Order by Job_Satisfaction ASC

-- KPI 13: Attrition by Education Field

select Education,
Count(*) as Total_Employees,
SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS attrition_count,
round(sum(case when Attrition ='Yes' Then 1 else 0 end)*100.0/Count(*),2) as Attrition_P
from HR_Data_1
group by Education

-- KPI 14: Rank Job Roles by Attrition Rate (Window Function + CTE)

with cte as (
select Job_Role,
Count(*) as Total_Employees,
SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS attrition_count,
round(sum(case when Attrition ='Yes' Then 1 else 0 end)*100.0/Count(*),2) as Attrition_P
from HR_Data_1
group by Job_Role

)

select 
	Job_Role,
	Total_Employees,
	attrition_count,
	Attrition_P,
	RANK() over(order by Attrition_P DESC) as attrition_rank
from cte


-- KPI 15: At-Risk Employees (Active + Overtime + Low Satisfaction)

select Employee_Number,
	   Gender,
	   Age,
	   Department,
	   Job_Role,
	   Monthly_Income,
	   Job_Satisfaction,
	   Work_Life_Balance,
	   Over_Time
from HR_Data_1
where Attrition ='No'
and Over_Time = 'Yes'
and Work_Life_Balance <= 2
and Job_Satisfaction <= 2
order by Monthly_Income ASC;