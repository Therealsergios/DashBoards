with t1 as (SELECT date,
                   sum(couriers_costs) as couriers_sum_cost
            FROM   (SELECT date,
                           courier_id,
                           case when extract(month
                    FROM   date) = 8 and orders_count >= 5 then orders_count * 150 + 400 when extract(month
                    FROM   date) = 9 and orders_count >= 5 then orders_count * 150 + 500 when extract(month
                    FROM   date) = 8 and orders_count < 5 then orders_count * 150 when extract(month
                    FROM   date) = 9 and orders_count < 5 then orders_count * 150 else 0 end as couriers_costs
                    FROM   (SELECT courier_id,
                                   time::date as date,
                                   count(order_id) as orders_count
                            FROM   courier_actions
                            WHERE  action = 'deliver_order'
                               and order_id not in (SELECT order_id
                                                 FROM   user_actions
                                                 WHERE  action = 'cancel_order')
                            GROUP BY 1, 2
                            ORDER BY 1, 2) it1) it2
            GROUP BY date
            ORDER BY date), t2 as (SELECT date,
                              sum(orders_costs) as orders_costs_sum
                       FROM   (SELECT date,
                                      case when extract(month
                               FROM   date) = 8 then orders_pack * 140 + 120000 when extract(month
                               FROM   date) = 9 then orders_pack * 115 + 150000 else 0 end as orders_costs
                               FROM   (SELECT creation_time::date as date,
                                              count(order_id) as orders_pack
                                       FROM   orders
                                       WHERE  order_id not in (SELECT order_id
                                                               FROM   user_actions
                                                               WHERE  action = 'cancel_order')
                                       GROUP BY creation_time::date) it3) it4
                       GROUP BY date
                       ORDER BY date), t12 as (SELECT t1.date,
                               t1.couriers_sum_cost + t2.orders_costs_sum as costs
                        FROM   t1 join t2
                                ON t1.date = t2.date), t3 as (SELECT it4.date,
                                     sum(price) as revenue
                              FROM   (SELECT creation_time::date as date,
                                             order_id,
                                             unnest(product_ids) as product_id
                                      FROM   orders
                                      WHERE  order_id not in (SELECT order_id
                                                              FROM   user_actions
                                                              WHERE  action = 'cancel_order')) it4 join products as p
                                      ON it4.product_id = p.product_id
                              GROUP BY it4.date
                              ORDER BY it4.date), t4 as (SELECT date,
                                  sum(nds) as tax
                           FROM   (SELECT date,
                                          order_id,
                                          case when name in ('сахар', 'сухарики', 'сушки', 'семечки', 'масло льняное', 'виноград', 'масло оливковое', 'арбуз', 'батон', 'йогурт', 'сливки', 'гречка', 'овсянка', 'макароны', 'баранина', 'апельсины', 'бублики', 'хлеб', 'горох', 'сметана', 'рыба копченая', 'мука', 'шпроты', 'сосиски', 'свинина', 'рис', 'масло кунжутное', 'сгущенка', 'ананас', 'говядина', 'соль', 'рыба вяленая', 'масло подсолнечное', 'яблоки', 'груши', 'лепешка', 'молоко', 'курица', 'лаваш', 'вафли', 'мандарины') then round(price * 10 / 110,
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                            2)
                                               else round(price * 20 / 120, 2) end as nds
                                   FROM   (SELECT creation_time::date as date,
                                                  order_id,
                                                  unnest(product_ids) as product_id
                                           FROM   orders
                                           WHERE  order_id not in (SELECT order_id
                                                                   FROM   user_actions
                                                                   WHERE  action = 'cancel_order')) it5 join products as p
                                           ON it5.product_id = p.product_id) it6
                           GROUP BY date
                           ORDER BY date), t5 as (SELECT t12.date,
                              t3.revenue,
                              t12.costs,
                              t4.tax
                       FROM   t12 join t3
                               ON t12.date = t3.date join t4
                               ON t3.date = t4.date)
SELECT date,
       revenue,
       costs,
       tax,
       revenue - (tax + costs) as gross_profit,
       sum(revenue) OVER(ORDER BY date rows between unbounded preceding and current row) as total_revenue,
       sum(costs) OVER(ORDER BY date rows between unbounded preceding and current row) as total_costs,
       sum(tax) OVER(ORDER BY date rows between unbounded preceding and current row) as total_tax,
       sum(revenue - (tax + costs)) OVER(ORDER BY date rows between unbounded preceding and current row) as total_gross_profit,
       round((revenue - (tax + costs)) * 100 / revenue, 2) as gross_profit_ratio,
       round(sum(revenue - (tax + costs)) OVER(ORDER BY date rows between unbounded preceding and current row) * 100 / sum(revenue) OVER(ORDER BY date rows between unbounded preceding and current row),
             2) as total_gross_profit_ratio
FROM   t5