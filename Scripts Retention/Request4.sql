SELECT start_month,
       start_date,
       day_number,
       percentage_of_users as retention
FROM   (SELECT dt,
               count(distinct user_id) as active_users,
               round(count(distinct user_id)::decimal / max(count(distinct user_id)) OVER(PARTITION BY start_date),
                     2) as percentage_of_users,
               start_date,
               date_trunc('month', start_date)::date as start_month,
               date_trunc('month', dt) as month,
               dt - start_date as day_number
        FROM   (SELECT user_id,
                       min(time::date) OVER(PARTITION BY user_id) as start_date,
                       time::date as dt
                FROM   user_actions) t1
        GROUP BY dt, start_date) t2
ORDER BY start_date, day_number