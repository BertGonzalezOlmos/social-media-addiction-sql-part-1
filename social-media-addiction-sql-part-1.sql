#Revisemos las tablas

select * from country_wise_analysis_addiction;
select * from screen_time_behavior;
select * from tiktok_instagram_global_100countries;


#Consultas
#1. Usuarios con mayor tiempo de uso

select
    user_id,
    country,
    platform,
    weekday_screen_hours
from screen_time_behavior
order by weekday_screen_hours desc
limit 10;

#2. Promedio de horas de sueño
select
    round(avg(sleep_hours),2) as avg_sleep_hours
from country_wise_analysis_addiction;

#3. Cantidad de usuarios por plataforma
select
    platform,
    count(*) as total_users
from screen_time_behavior
group by platform
order by total_users desc;

#4. Promedio de uso de pantalla por plataforma
select
   platform,
   count(*) as total_users,
   round(avg(weekday_screen_hours),2) as avg_weekday_hours,
   round(avg(weekend_screen_hours), 2) as avg_weekend_hours
from screen_time_behavior
group by platform
order by avg_weekend_hours desc;

#5. Países con mayor addiction_score
select
   country,
   tiktok_minutes_daily,
   instagram_minutes_daily,
   sleep_hours,
   attention_span_score,
   addiction_score,
   addiction_rank
from country_wise_analysis_addiction
order by addiction_score desc
limit 10;

#6. Promedio de foco y actividad física por grupo de edad
select
    age_group,
    round(avg(focus_span_minutes), 2) as avg_focus_span,
    round(avg(physical_activity_hours_weekly), 2) as avg_physical_activity
from screen_time_behavior
group by age_group
order by avg_focus_span desc;

#7. Uso promedio de tiktok e instagram por año
select
    year,
    round(avg(tiktok_minutes_daily), 2) as avg_tiktok_minutes,
    round(avg(instagram_minutes_daily), 2) as avg_instagram_minutes
from tiktok_instagram_global_100countries
group by year
order by year;

#8. Comparación de uso por país y plataforma
select
    country,
    platform,
    count(*) as total_users,
    round(avg(weekday_screen_hours), 2) as avg_weekday_hours,
    round(avg(weekend_screen_hours), 2) as avg_weekend_hours
from screen_time_behavior
group by country, platform
order by country, avg_weekend_hours desc;

#9. Ranking de países por riesgo digital
select
    country,
    tiktok_minutes_daily,
    instagram_minutes_daily,
    sleep_hours,
    addiction_score,
    dopamine_dependency_score,
    attention_span_score,
    round(
        (
            addiction_score * 0.40 +
            dopamine_dependency_score * 0.25 +
            ((tiktok_minutes_daily + instagram_minutes_daily) / 300 * 100) * 0.20 +
            ((10 - sleep_hours) / 10 * 100) * 0.10 +
            (100 - attention_span_score) * 0.05
        ),
        2
    ) as digital_risk_index,
    case
        when (
            addiction_score * 0.40 +
            dopamine_dependency_score * 0.25 +
            ((tiktok_minutes_daily + instagram_minutes_daily) / 300 * 100) * 0.20 +
            ((10 - sleep_hours) / 10 * 100) * 0.10 +
            (100 - attention_span_score) * 0.05
        ) >= 45 then 'riesgo alto'
        when (
            addiction_score * 0.40 +
            dopamine_dependency_score * 0.25 +
            ((tiktok_minutes_daily + instagram_minutes_daily) / 300 * 100) * 0.20 +
            ((10 - sleep_hours) / 10 * 100) * 0.10 +
            (100 - attention_span_score) * 0.05
        ) >= 35 then 'riesgo medio'
        else 'riesgo bajo'
    end as risk_level
from country_wise_analysis_addiction
order by digital_risk_index desc;


