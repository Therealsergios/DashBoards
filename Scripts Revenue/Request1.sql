with t1 as (SELECT creation_time,
                   order_id,
                   unnest(product_ids) as product_id
            FROM   orders), t2 as (SELECT creation_time,
                              order_id,
                              t1.product_id,
                              price
                       FROM   products as p join t1
                               ON t1.product_id = p.product_id), t3 as (SELECT creation_time::date as date,
                                                count(order_id) as order_counts,
                                                sum(price) as revenue
                                         FROM   t2
                                         WHERE  order_id not in (SELECT order_id
                                                                 FROM   user_actions
                                                                 WHERE  action = 'cancel_order')
                                         GROUP BY 1)
SELECT date,
       revenue,
       sum(revenue) OVER(ORDER BY date rows between unbounded preceding and current row) as total_revenue,
       round(revenue::decimal * 100 / lag(sum(revenue)) OVER(ORDER BY date rows between unbounded preceding and current row) - 100,
             2) as revenue_change
FROM   t3
GROUP BY date, revenue