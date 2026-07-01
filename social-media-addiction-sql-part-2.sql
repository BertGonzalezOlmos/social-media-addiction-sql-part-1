#Parte II

# 1. Países con mayor tiempo total combinado en tiktok e instagram
select
    country,
    round(tiktok_minutes_daily + instagram_minutes_daily, 2) as total_social_minutes,
    tiktok_minutes_daily,
    instagram_minutes_daily
from country_wise_analysis_addiction
order by total_social_minutes desc
limit 10; 

#2. Países donde tiktok se usa más que instagram 
select
    country,
    instagram_minutes_daily,
    tiktok_minutes_daily,
    round(tiktok_minutes_daily - instagram_minutes_daily, 2) as instagram_gap
from country_wise_analysis_addiction
where tiktok_minutes_daily > instagram_minutes_daily
order by instagram_gap desc;

#3. Promedio de uso de pantalla por genero 
select
    gender,
    count(*) as total_users,
    round(avg(weekday_screen_hours),2) as avg_weekday_screen,
    round(avg(weekend_screen_hours),2) as avg_weekend_screen
from screen_time_behavior
group by gender
order by avg_weekend_screen desc;

#4. Grupos de edad con mayor uso en fin de semana
select
   age_group,
   count(*) as total_users,
   round(avg(weekend_screen_hours),2) as avg_weekend_screen
from screen_time_behavior
group by age_group
order by avg_weekend_screen desc;

#5. Plataforma con mayor frecuencia multitarea
select
    platform,
    round(avg(multitasking_frequency),2) as avg_multitasking_frequency,
    count(*) as total_users
from screen_time_behavior
group by platform
order by avg_multitasking_frequency desc;

#6.Países con mayor tiempo de concentración promedio
select
    country,
    round(avg(focus_span_minutes),2) as avg_focus_span
from screen_time_behavior
group by country
order by avg_focus_span desc
limit 10;

#7.Países con mayor actividad físical semanal
select
    country,
	round(avg(physical_activity_hours_weekly),2) as avg_physical_activity
from screen_time_behavior
group by country
order by avg_physical_activity asc
limit 10; 

# 8. Comparación entre actividad física y tiempo de pantalla por país

select
    country,
    round(avg(weekday_screen_hours), 2) as avg_weekday_screen,
    round(avg(weekend_screen_hours), 2) as avg_weekend_screen,
    round(avg(physical_activity_hours_weekly), 2) as avg_physical_activity
from screen_time_behavior
group by country
order by avg_weekend_screen desc;


