with t1 as (SELECT creation_time,
                   order_id,
                   unnest(product_ids) as product_id
            FROM   orders), t2 as (SELECT creation_time::date as date,
                              order_id,
                              t1.product_id,
                              price
                       FROM   products as p join t1
                               ON t1.product_id = p.product_id), t3 as (SELECT date,
                                                count(order_id) as order_counts,
                                                sum(price) as revenue
                                         FROM   t2
                                         WHERE  order_id not in (SELECT order_id
                                                                 FROM   user_actions
                                                                 WHERE  action = 'cancel_order')
                                         GROUP BY 1), u1 as (SELECT date,
                           order_id
                    FROM   (SELECT DISTINCT user_id,
                                            min(time::date) OVER(PARTITION BY user_id) as date
                            FROM   user_actions) t1 join user_actions using(user_id)
                    WHERE  date = time::date
                       and order_id not in(SELECT order_id
                                        FROM   user_actions
                                        WHERE  action = 'cancel_order')), u3 as (SELECT u1.date,
                                                count(u1.order_id) as nu_orders_count,
                                                sum(price) as new_users_revenue
                                         FROM   u1 join t2
                                                 ON u1.order_id = t2.order_id
                                         GROUP BY u1.date)
SELECT t3.date,
       revenue,
       new_users_revenue,
       round(new_users_revenue::decimal *100 / revenue, 2) as new_users_revenue_share,
       round((revenue - new_users_revenue)::decimal *100 / revenue,
             2) as old_users_revenue_share
FROM   t3 join u3
        ON t3.date = u3.date
ORDER BY t3.date