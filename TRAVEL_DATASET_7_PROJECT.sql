create database travel_project;
use travel_project;

rename table cleaned_travel_data to travel_data;
select * from travel_data;

show tables;
describe travel_data;
# total customer
select count(*) from travel_data;
# 4888

# kitne customer ne package karida 
select count(*)
from travel_data
where prodtaken = "Yes";
# 920 logo ne karida

# kitne customer ne package nhi karida
select count(*)
from travel_data
where prodtaken = "NO";
# 3968 ne nhi karida hai 

# marital me kisne jyda package liya 
select MaritalStatus, count(*) as purchage_package 
from travel_data
where prodtaken = "Yes"
group by MaritalStatus;

/* 
Single	470
Divorced	124
Married	326
*/

# jiske pass passport hai unhone kitne logo ne package purchage kiya 

select passport , count(*) as purchage_package 
from travel_data
where prodtaken = "Yes"
group by passport;
# 494 logo ke passport walo ne package liya hai 

#  male or female me kiska conversion jyda hai 

select gender , count(*) customer,
sum(case when prodtaken ="Yes" then 1 else 0 end) as purchage,
round(sum(case when prodtaken = "Yes" then 1 else 0 end ) * 100 /count(*) , 2) as conversion_rate
from travel_data
group by gender;
/*
Female	1972	342	17.34
Male	2916	578	19.82
*/
# age group me kiska conversion jyda hai 
select 
case
     when age between 18 and 25 then "18-25"
     when age between 26 and 35 then "26-35"
     when age between 36 and 45 then "36-45"
     when age between 46 and 55 then "46-55"
     else "56+"
end as age_group,
count(*) customer,
sum(case when prodtaken = "Yes" then 1 else 0 end) purchage,
round(sum(case when prodtaken = "Yes" then 1 else 0 end) *100 / count(*) , 2) as conversion_rate
from travel_data
group by age_group
order by conversion_rate desc;
/*
18-25	347	143	41.21
26-35	1805	397	21.99
56+	200	41	20.50
36-45	1762	236	13.39
46-55	774	103	13.31
*/
# kis designation ka conversion jyda hai 

select designation , count(*) customer,
sum(case when prodtaken = "Yes" then 1 else 0 end) as purchage,
round(sum(case when prodtaken = "Yes" then 1 else 0 end)*100 / count(*),2) as conversion_rate
from travel_data
group by designation 
order by conversion_rate desc;
/* executive ka jyda hai 
Executive	1842	552	29.97
Senior Manager	742	124	16.71
Manager	1732	204	11.78
VP	230	20	8.70
AVP	342	20	5.85
*/
# follow ups ka purchage per kya effect padega 

select numberoffollowups, count(*) as customer,
sum(case when prodtaken="Yes" then 1 else 0 end ) as purchage,
round(sum(case when prodtaken = "Yes" then 1 else 0 end )*100 / count(*),2) as conversion_rate
from travel_data
group by numberoffollowups
order by conversion_rate desc;

# followup jaise jaise badega waise hi conversion rate bhi bad rhi hai

# overall conversion rate 

select count(*) as customer,
sum(case when prodtaken ="Yes" then 1 else 0 end ) as purchase,
round(sum(case when prodtaken = "Yes" then 1 else 0 end)*100 / count(*) ,2) as conversion_rate
from travel_data;
/*
4888 customer hai 	920	ne purchase kiya 18.82% conversion rate hai 
*/

#  Marital status ke hisab se kaun zyada kharidta hai?

select maritalstatus , count(*) as customer,
sum(case when prodtaken = "Yes" then 1 else 0 end ) purchase,
round(sum(case when prodtaken = "Yes" then 1 else 0 end)*100 / count(*) , 2) as conversion_rate
from travel_data
group by maritalstatus;

/* 
singke wale ka sabse jyda hai divorced wale ka sbse kam hai 
*/

# Kis occupation wale zyada kharidte hain

select occupation , count(*) as customer,
sum(case when prodtaken = "Yes" then 1 else 0 end) as purchase,
round(sum(case when prodtaken ="Yes" then 1 else 0 end)*100 / count(*), 2) as conversion_rate
from travel_data
group by occupation;
/*
Salaried	2368	414	17.48
Free Lancer	2	2	100.00
Small Business	2084	384	18.43
Large Business	434	120	27.65
*/

#  q - Income group ka conversion kya hai

select 
case 
    when monthlyincome<20000 then "below 20K"
    when monthlyincome< 25000 then "20k to 25k"
    when monthlyincome< 30000 then "25k to 30k"
    when monthlyincome< 35000 then "30k to 35k"
    else "35+"
end as income_group,
count(*) as customer,
sum(case when prodtaken ="Yes" then 1 else 0 end)purchase ,
round(sum(case when prodtaken = "Yes" then 1 else 0 end )*100 / count(*) ,2) as conversion_rate
from travel_data
group by income_group
order by conversion_rate desc;
/*
below 20K	1040	284	27.31
20k to 25k	2488	459	18.45
25k to 30k	770	117	15.19
30k to 35k	382	39	10.21
35+	208	21	10.10
sabse jyda 20k walo ka conversion rate jyda hai 
*/

# Kis city tier par focus karein
select citytier, count(*) as customer,
sum(case when prodtaken = "Yes" then 1 else 0 end) as purchase,
round(sum(case when prodtaken = "Yes" then 1 else 0 end)*100 /count(*) , 2) as conversion_rate
from travel_data
group by citytier
order by conversion_rate desc;

# Kaunsa package sabse zyada bikta hai

select productpitched , count(*) as customer, 
sum(case when prodtaken="Yes" then 1 else 0 end) as purchase,
round(sum(case when prodtaken = "Yes" then 1 else 0 end)*100 /count(*) , 2) as conversion_rate
from travel_data
group by productpitched
order by conversion_rate desc;
# basic wala 29.97 conversion_rate ke saath sabse upper hai 

# q - Kis designation ko kaunsa package pitch hota hai
select designation , productpitched , count(*) as customer,
sum(case when prodtaken = "Yes" then 1 else 0 end) as purchase,
round(sum(case when prodtaken = "Yes" then 1 else 0 end)*100 / count(*),2) as conversion_rate
from travel_data
group by designation,productpitched
order by conversion_rate desc;

# executive ka basic 1842 customer ke sath 552 purchase kiya jiska conversion rate 29.97 hai jo sabse jyda hai 

# q - Kis property star pasand wale zyada kharidte hain

select preferredpropertystar, count(*) as customer ,
sum(case when prodtaken = "Yes" then 1 else 0 end) as purchase,
round(sum(case when prodtaken = "Yes" then 1 else 0 end)*100 / count(*),2) as conversion_rate
from travel_data
group by preferredpropertystar
order by conversion_rate desc;
# 5 wale jyda karid karte hain

# q - typeofcontact me kiska conversion rate accha hai 

select typeofcontact , count(*) as customer,
sum(case when prodtaken = "Yes" then 1 else 0 end) as purchase,
round(sum(case when prodtaken = "Yes" then 1 else 0 end)*100 / count(*) , 2) as conversion_rate
from travel_data
group by typeofcontact
order by conversion_rate desc;

# company invited walo ka jyda hai 1419 customer or purchase 310 ke saath conversion rate 21.85 hai


select durationofpitch , count(*) as customer,
sum(case when prodtaken = "Yes" then 1 else 0 end) as purchase,
round(sum(case when prodtaken = "Yes" then 1 else 0 end)*100 / count(*) , 2) as conversion_rate
from travel_data
group by durationofpitch
order by conversion_rate desc;

# 31 wale ki durationofpicth sabse jyda hai or 37.35 conversion rate hai 

# q - duaration pitch kitni lambhi hona chahiye 

select 
case 
    when durationofpitch< 10 then "0-10"
    when durationofpitch< 20 then "11-20"
    when durationofpitch< 30 then "21-30"
    else "31+"
end as pitch_min,
count(*) as customer,
sum(case when prodtaken = "Yes" then 1 else 0 end) as purchase,
round(sum(case when prodtaken = "Yes" then 1 else 0 end)*100 / count(*) , 2) as conversion_rate
from travel_data
group by pitch_min
order by conversion_rate desc;

# 31+ walo ka sabse jyda conversion rate 24.63 hai jisme customer 471 hai or purchase kiya hai 116

# q - Pitch satisfaction score ka asar kya hai

select pitchsatisfactionscore , count(*) as customer,
sum(case when prodtaken = "Yes" then 1 else 0 end) as purchase,
round(sum(case when prodtaken = "Yes" then 1 else 0 end)*100 / count(*) , 2) as conversion_rate
from travel_data
group by pitchsatisfactionscore
order by pitchsatisfactionscore desc; 
-- insight:
/*
5	970	210	21.65
4	912	162	17.76
3	1478	316	21.38
2	586	88	15.02
1	942	144	15.29
*/

# Passport hone se kya fark padta hai

select passport , count(*) as customer,
sum(case when prodtaken = "Yes" then 1 else 0 end) as purchase,
round(sum(case when prodtaken = "Yes" then 1 else 0 end)*100 / count(*) , 2) as conversion_rate
from travel_data
group by passport
order by conversion_rate desc; 

-- insight: jinke pass passport hai unka conversion rate jyda hai 

select owncar , count(*) as customer, 
sum(case when prodtaken="Yes" then 1 else 0 end) as purchase,
round(sum(case when prodtaken="Yes" then 1 else 0 end)*100 / count(*),2) conversion_rate
from travel_data
group by owncar
order by conversion_rate desc;

-- insight: jiske pass car nhi hai wo jyda purchase karte hai 

select numberoftrips , count(*) customer,
sum(case when prodtaken ="Yes" then 1 else 0 end) as purchase,
round(sum(case when prodtaken ="Yes" then 1 else 0 end)*100 /count(*),2) conversion_rate
from travel_data
group by numberoftrips
order by numberoftrips desc;
-- insight: jyda trip wale jyda purchase nhi karte hai lekin 19 20 wale trip walo ka conversion rate jyda hai kyoki usme ek hi customer hai or ek hi purchase kiya hai 

select numberofchildrenvisiting , count(*) customer,
sum(case when prodtaken ="Yes" then 1 else 0 end) as purchase,
round(sum(case when prodtaken ="Yes" then 1 else 0 end)*100 /count(*),2) conversion_rate
from travel_data
group by numberofchildrenvisiting
order by conversion_rate desc;
-- insight: bacche hone frq pad rha hai conversion rate bad rha hai 

-- Best target segment

select maritalstatus, passport , designation,
sum(case when prodtaken ="Yes" then 1 else 0 end) as purchase,
round(sum(case when prodtaken ="Yes" then 1 else 0 end)*100 /count(*),2) conversion_rate
from travel_data
group by maritalstatus, passport , designation
order by conversion_rate desc
limit 5;
-- insight: jiska marital status single hai passport hai designation executive hai or purchase sabse jyda hai or conversion sabse jyda hai 

select prodtaken,
round(avg(monthlyincome),2) as avg_income,
round(avg(age),1) as avg_age,
round(avg(durationofpitch),2) avg_pitch
from travel_data
group by prodtaken;
-- insight:
-- product karid karne walo ka avg income 22178.89 hai avg age 34.8 ,avg pitch 16.68 hai isse jyda no wale ke hai buss inka avg pitch 15.06 baki income or age jyda hai 


select * from travel_data;





