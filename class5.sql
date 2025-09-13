#NUMERIC FUNCTIONS
 #(1)  SCALAR FUNCTIONS:
 #These are applied to a range of values giving results for each values
 
 
 #(2)  AGGREGATE FUNCTIONS:
 #These are functions that are applied to a range of cells either across a row or across a column
 
 #Scalar functions include:
 select abs(-10);  #it converts negatives to positives
 
 select ceil(9.5);  #ceiling func rounds decimals to the nearest (upper) whole number. it doesn'table
                        #roundup and rounddown, as in maths
                        
select floor (29.9);  #this is opposite of ceiling func

select round(10.26675,2);  #this rounds up/down as in math (2.d.p as in this case)

select mod (13,2);   #gives us the remainder of the quotient of 13 and 2

select power(4,3);  #4 raised to the power of 3

select sqrt (256);  #finds the square root of 256

select rand ();   #generate random values between 0 and 1

select description , count(description) from md_water_services.well_pollution as count
group by description
having count_of_records > 500
order by count_of_records desc;

select type_of_water_source, sum(number_of_people_served) as total from water_source
group by type_of_water_source
having total = '4841724';   

SELECT 
    name, region, SUM(pop_n) AS population
FROM
    md_water_services.global_water_access
WHERE
    region LIKE ('%Africa%')
GROUP BY name , region
HAVING population > 10000;


#1
select avg(time_in_queue) from visits;

#2
select max(visit_count) from visits;

#3
select avg(number_of_people_served) from water_source;

#4
select max(subjective_quality_score) from water_quality;

#5
select round(avg(pollutant_ppm), 1) from well_pollution;

#6
select assigned_employee_id, max(visit_count) from visits
group by assigned_employee_id;

#7
select concat (employee_name, '-', position) from employee;


#8
update employee
set employee_name= trim(employee_name);

#9
update well_pollution
set pollutant_ppm = round(pollutant_ppm, 2);

#10
update employee
set phone_number = concat('+234', right(phone_number, 9));



select position , count(position) from md_water_services.employee
where address like('%avenue')
group by position;     

#Aggregate func
select avg(time_in_queue) as average_time_in_queue from visits;

select ceil(sum(pop_n)), year as population_sum
from global_water_access group by year;

select concat(left(employee_name,1),
lower(substring(employee_name,
position(' ' in employee_name)+1,
length(employee_name) - position(' ' in employee_name))), '@gmail.com') as email from employee;


#string functions
select upper(employee_name) as upper from employee;
select lower(employee_name) as upper from employee;

select ltrim(employee_name) as upper from employee;
select rtrim(employee_name) upper from employee;

select length(employee_name) as length from employee;

select position('a' in employee_name) as indx from employee;

select employee_name, right(address, 4) as extra_road from employee
where address like ('%Road%');

select employee_name, left(address, 3) as extra_road from employee
where employee_name like ('%A%');

select
substring(employee_name, position(' ' in employee_name)+1,
length(employee_name) - position(' ' in employee_name)) as last_name from employee;

select substring(employee_name,1, length(employee_name) - position(' ' in employee_name)) as first_name 
from employee;
                
                
update global_water_access
set pop_n = ceil(pop_n*1000);



select round(avg(wat_bas_r),4) from global_water_access;
 
update global_water_access
set wat_bas_r = round(avg(wat_bas_r),4)
where wat_bas_r is null;                