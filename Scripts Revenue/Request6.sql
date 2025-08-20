with t1 as (SELECT order_id,
                   unnest(product_ids) as product_id
            FROM   orders
            WHERE  order_id not in (SELECT order_id
                                    FROM   user_actions
                                    WHERE  action = 'cancel_order')), t2 as (SELECT name,
                                                sum(price) as revenue
                                         FROM   t1 join products as p
                                                 ON t1.product_id = p.product_id
                                         GROUP BY name
                                         ORDER BY 2 desc), t3 as (SELECT name,
                                revenue,
                                sum(revenue) OVER() as total_price,
                                round(revenue::decimal * 100 / sum(revenue) OVER(), 2) as share_in_revenue
                         FROM   t2)
SELECT case when share_in_revenue < 0.5 then 'ДРУГОЕ'
            else name end as product_name,
       sum(revenue) as revenue,
       sum(share_in_revenue) as share_in_revenue
FROM   t3
GROUP BY 1
ORDER BY 2 desc