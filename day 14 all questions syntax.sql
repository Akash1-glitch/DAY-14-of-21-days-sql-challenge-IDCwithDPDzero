-- Show all staff members and their schedule information (including those with no schedule entries).
use hospital;
select s.staff_id,
s.staff_name,
s.role,
s.service, count(ss.week) AS weeks_scheduled ,
sum(coalesce(ss.present,0)) AS weeks_present
from staff s left join staff_schedule ss on s.staff_id= ss.staff_id
group by s.staff_name,s.staff_id,s.role,s.service;

-- 2-- List all services from services_weekly and their corresponding staff 
-- (show services even if no staff assigned).
select distinct sw.service, s.staff_name from services_weekly sw left join
 staff s on sw.service=s.service;
 
 
 -- 3-- Display all patients and their service's weekly statistics (if available).
select distinct p.name,sw.service,sw.patient_satisfaction,sw.patients_admitted from 
patients p left join services_weekly sw on p.service=sw.service;


-- ### Daily Challenge:

-- **Question:** Create a staff utilisation report showing all staff members (staff_id, staff
-- _name, role, service) and the count of weeks they were present (from staff_schedule). 
-- Include staff members even if they have no schedule records. Order by weeks present
--  descending.
SELECT 
	s.staff_id,
	s.staff_name,
	s.role,
	s.service, 
	COALESCE(SUM(ss.present), 0) AS weeks_present 
FROM  
	staff s 
	LEFT JOIN 
		staff_schedule ss ON   s.staff_id =ss.staff_id 
	GROUP BY
		s.staff_id,s.staff_name,s.role,s.service 
	ORDER BY weeks_present DESC;

