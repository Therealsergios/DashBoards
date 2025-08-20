with u1 as (SELECT time::date as date,
                   count(order_id) as orders
            FROM   user_actions
            WHERE  order_id not in (SELECT order_id
                                    FROM   user_actions
                                    WHERE  action = 'cancel_order')
            GROUP BY 1
            ORDER BY 1), u2 as (SELECT time::date as date,
                           user_id,
                           order_id,
                           row_number() OVER(PARTITION BY user_id
                                             ORDER BY order_id) as rn
                    FROM   user_actions
                    WHERE  order_id not in (SELECT order_id
                                            FROM   user_actions
                                            WHERE  action = 'cancel_order')), u21 as (SELECT date,
                                                 count(order_id) as first_orders
                                          FROM   u2
                                          WHERE  rn = 1
                                          GROUP BY date), u3 as (SELECT date,
                              count(distinct order_id) as new_users_orders
                       FROM   (SELECT DISTINCT user_id,
                                               min(time::date) OVER(PARTITION BY user_id) as date
                               FROM   user_actions) t1 join user_actions using(user_id)
                       WHERE  date = time::date
                          and order_id not in(SELECT order_id
                                           FROM   user_actions
                                           WHERE  action = 'cancel_order')
                       GROUP BY date)
SELECT u1.date,
       u1.orders,
       u21.first_orders,
       u3.new_users_orders,
       round(u21.first_orders / u1.orders::decimal * 100, 2) as first_orders_share,
       round(u3.new_users_orders / u1.orders::decimal * 100, 2) as new_users_orders_share
FROM   u1 join u21
        ON u1.date = u21.date join u3
        ON u21.date = u3.date