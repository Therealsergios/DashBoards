with co as (SELECT extract(hour
            FROM   creation_time)::int as hour, count(order_id) as canceled_orders
            FROM   orders
            WHERE  order_id in (SELECT order_id
                                FROM   user_actions
                                WHERE  action = 'cancel_order')
            GROUP BY 1
            ORDER BY 1), cd as (SELECT extract(hour
                    FROM   creation_time)::int as hour, count(order_id) as successful_orders
                    FROM   orders
                    WHERE  order_id not in (SELECT order_id
                                            FROM   user_actions
                                            WHERE  action = 'cancel_order')
                    GROUP BY 1
                    ORDER BY 1)
SELECT co.hour::int,
       canceled_orders,
       successful_orders,
       round(canceled_orders::decimal / (canceled_orders + successful_orders),
             3) as cancel_rate
FROM   co join cd
        ON co.hour = cd.hour