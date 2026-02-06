use aps;

-- Satisfaction Rate
select concat(round(100*sum(case when satisfaction="satisfied" then 1 else 0 end)/ count(*),2),'%') as Satisfaction_rate from airline_passenger_satisfaction;

-- Total no. of passengers
select count(*) from airline_passenger_satisfaction;

-- Categroize in terms of Percent of Gender
select concat(Round(100*sum(case when gender="Male" then 1 else 0 end)/count(*),0),'%') as Male_Percentage, 
concat(Round(100*sum(case when gender="Female" then 1 else 0 end)/count(*),0),'%') as Female_Percentage from airline_passenger_satisfaction;

-- Categroize in terms of Percent of Class
select concat(Round(100*sum(case when Class="Economy" then 1 else 0 end)/count(*),0),'%') as Economy_Percentage, 
concat(Round(100*sum(case when Class="Economy Plus" then 1 else 0 end)/count(*),0),'%') as Economy_Plus_Percentage,
concat(Round(100*sum(case when Class="Business" then 1 else 0 end)/count(*),0),'%') as Business_Percentage from airline_passenger_satisfaction;

-- Categroize in terms of Percent of Age Group
select Age_Group, concat(round(100*(count(*)/sum(count(*)) over()),0),'%') as Age_Group_Percentage from 
(select case when age<18 then "Under 18" 
					when age>=18 and age<=30 then "18-30" 
					when age>30 and age<=60 then "31-60" 
					when age>60 then "60+" else 0 end as Age_Group from airline_passenger_satisfaction) as t
Group by Age_Group;

-- Categroize in terms of Percent of Cx types
select concat(round(100*sum(case when Customer_Type="First-time" then 1 else 0 end)/count(*),0),'%') as First_Time_Cx,
		concat(round(100*sum(case when Customer_Type="Returning" then 1 else 0 end)/count(*),0),'%') as Returning_Cx from airline_passenger_satisfaction;
        
-- Categroize in terms of Percent of Purpose
select concat(round(100*sum(case when Type_of_Travel="Personal" then 1 else 0 end)/count(*),0),'%') as Personal_TOT,
		concat(round(100*sum(case when Type_of_Travel="Business" then 1 else 0 end)/count(*),0),'%') as Business_TOT from airline_passenger_satisfaction;

-- Dissatisfaction insights of class
select concat(round(100*sum(case when class="Economy" and satisfaction="Neutral or Dissatisfied" then 1 else 0 end)/
						sum(case when class="Economy" then 1 else 0 end),0),'%') as Dissatisfaction_Economy, 
        concat(round(100*sum(case when class="Economy plus" and satisfaction="Neutral or Dissatisfied" then 1 else 0 end)/
						sum(case when class="Economy plus" then 1 else 0 end),0),'%') as Dissatisfaction_Economy_plus,
		concat(round(100*sum(case when class="Business" and satisfaction="Neutral or Dissatisfied" then 1 else 0 end)/
						sum(case when class="Business" then 1 else 0 end),0),'%') as Dissatisfaction_Business
                        									from airline_passenger_satisfaction;      

-- Dissatisfaction insights of age
Select concat(round(100*sum(case when age<18 and satisfaction="Neutral or Dissatisfied" then 1 else 0 end)/
						sum(case when age<18 then 1 else 0 end),0),'%') as Dissatisfaction_Under_18,
		concat(round(100*sum(case when age>=18 and age<=30 and satisfaction="Neutral or Dissatisfied" then 1 else 0 end)/
						sum(case when age>=18 and age<=30 then 1 else 0 end),0),'%') as Dissatisfaction_18_30,
		concat(round(100*sum(case when age>30 and age<=60 and satisfaction="Neutral or Dissatisfied" then 1 else 0 end)/
						sum(case when age>30 and age<=60 then 1 else 0 end),0),'%') as Dissatisfaction_31_60, 
		concat(round(100*sum(case when age>60 and satisfaction="Neutral or Dissatisfied" then 1 else 0 end)/
						sum(case when age>60 then 1 else 0 end),0),'%') as Dissatisfaction_above_60 
                        from airline_passenger_satisfaction;
                        
-- Dissatisfaction insights of Cx_type
select concat(round(100*sum(case when Customer_Type="First-time" and satisfaction="Neutral or Dissatisfied" then 1 else 0 end)/
						sum(case when Customer_Type="First-time" then 1 else 0 end),0),'%') as Dissatisfaction_First_time_Cx, 
	   concat(round(100*sum(case when Customer_Type="Returning" and satisfaction="Neutral or Dissatisfied" then 1 else 0 end)/
						sum(case when Customer_Type="Returning" then 1 else 0 end),0),'%') as Dissatisfaction_Returning_Cx from airline_passenger_satisfaction;
                        
-- Dissatisfaction insights of Purpose
select concat(round(100*sum(case when Type_of_Travel="Personal" and satisfaction="Neutral or Dissatisfied" then 1 else 0 end)/
						sum(case when Type_of_Travel="Personal" then 1 else 0 end),0),'%') as Dissatisfaction_Personal, 
	   concat(round(100*sum(case when Type_of_Travel="Business" and satisfaction="Neutral or Dissatisfied" then 1 else 0 end)/
						sum(case when Type_of_Travel="Business" then 1 else 0 end),0),'%') as Dissatisfaction_Business from airline_passenger_satisfaction;
                                                                                                   
                                                                            
        
