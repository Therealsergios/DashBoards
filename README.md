# DashBoards
### Построение DashBoard в рамках сервиса доставки продуктов для целей определения активностей пользователей и курьеров, доходности с продажи продуктов и метрик удержания пользователей - Retention

В рамках формирования запросов SQL (PostgreSQL) выполнялась работа с таблицами:

user_actions

|action|order_id|time|user_id|
|------|--------|----|-------|
|varchar|int|timestamp|int|
|действие|id заказа|дата активности|id пользователя|

courier_actions

|action|order_id|time|courier_id|
|------|--------|----|-------|
|varchar|int|timestamp|int|
|действие|id заказа|дата активности|id курьера|

orders

|creation_time|order_id|product_ids|
|-------------|--------|-----------|
|timestamp|int|array|
|время создания|id заказа|id продуктов|

products

|name|price|product_id|
|----|-----|----------|
|timestamp|int|array|
|наименование товара|цена|id продукта|

---
## Users and Couriers Statistics
1. Анализ роста аудитории сервиса:
- Число новых покупателей
- Число новых курьеров
- Общее число пользователей на текущий день
- Общее число курьеров на текущий день

[Запрос SQL 1](https://github.com/Therealsergios/DashBoards/blob/main/Scripts%20User%20and%20Couriers/Request1.sql)

2. Динамика показателей в относительных величинах
- Прирост числа новых пользователей
- Прирост числа новых курьеров
- Прирост общего числа пользователей
- Прирост общего числа курьеров

[Запрос SQL 2](https://github.com/Therealsergios/DashBoards/blob/main/Scripts%20User%20and%20Couriers/Request2.sql)

3. Доля платящих пользователей и активных курьеров от общего числа
- Число платящих пользователей
- Число активных курьеров
- Доля платящих пользователей
- Доля активных курьеров

[Запрос SQL 3](https://github.com/Therealsergios/DashBoards/blob/main/Scripts%20User%20and%20Couriers/Request3.sql)

4. Оценка кол-ва сделанных заказов пользователями
- Доля пользователей с одним заказом в день
- Доля пользователей с несколькими заказами в день

[Запрос SQL 4](https://github.com/Therealsergios/DashBoards/blob/main/Scripts%20User%20and%20Couriers/Request4.sql)

5. Оценка заказов
- Общее число заказов
- Число первых заказов
- Число заказов новых пользователей
- Доля первых заказов в общем числе
- Доля заказов новых пользователей в общем числе

[Запрос SQL 5](https://github.com/Therealsergios/DashBoards/blob/main/Scripts%20User%20and%20Couriers/Request5.sql)

6. Нагрузка на курьеров
- Число платящих пользователей на курьера
- Число заказов на курьера

[Запрос SQL 6](https://github.com/Therealsergios/DashBoards/blob/main/Scripts%20User%20and%20Couriers/Request6.sql)

7. Качество работы курьеров
- Среднее время от заказа до доставки

[Запрос SQL 7](https://github.com/Therealsergios/DashBoards/blob/main/Scripts%20User%20and%20Couriers/Request7.sql)

8. Почасовая нагрузка на сервис
- Число доставленных заказов
- Число отмененных заказов
- Доля отмененных заказов

[Запрос SQL 8](https://github.com/Therealsergios/DashBoards/blob/main/Scripts%20User%20and%20Couriers/Request8.sql)

Итоговые дашборды

[Users and Couriers Statistics](https://github.com/Therealsergios/DashBoards/blob/main/Dashboards/Uses%20and%20Couriers%20Statistics.png)

[Users and Orders Statistics](https://github.com/Therealsergios/DashBoards/blob/main/Dashboards/Users%20and%20Orders%20Statistics.png)

## Revenue
### Сумма затрат на хранение, упаковку и доставку товаров высчитывалась отдельно в запросе (7)
1. Выручка
- Выручка за день
- Суммарная выручка на текущий день
- Прирост выручки, полученной в текущий день

[Запрос SQL 1](https://github.com/Therealsergios/DashBoards/blob/main/Scripts%20Revenue/Request1.sql)

2. Метрики ARPU, ARPPU, AOV по дням
- ARPU
- ARPPU
- AOV

[Запрос SQL 2](https://github.com/Therealsergios/DashBoards/blob/main/Scripts%20Revenue/Request2.sql)

3. Метрики Running ARPU, ARPPU, AOV по дням
- Running ARPU
- Running ARPPU
- Running AOV

[Запрос SQL 3](https://github.com/Therealsergios/DashBoards/blob/main/Scripts%20Revenue/Request3.sql)

4. Метрики ARPU, ARPPU, AOV по дням недели
- ARPU
- ARPPU
- AOV

[Запрос SQL 4](https://github.com/Therealsergios/DashBoards/blob/main/Scripts%20Revenue/Request4.sql)

5. Доля выручки новых заказов
- Выручка в текущий день
- Выручка с заказов новых пользователей в текущий день
- Доля выручки с заказов новых пользоватлей
- Доля выручки остальных пользователей

[Запрос SQL 5](https://github.com/Therealsergios/DashBoards/blob/main/Scripts%20Revenue/Request5.sql)

6. Спрос на товары
- Суммарная выручка от продажи товара за период
- Доля выручки товара

[Запрос SQL 6](https://github.com/Therealsergios/DashBoards/blob/main/Scripts%20Revenue/Request6.sql)

7. Валовая прибыль сервиса
- Выручка в текущий день
- Затраты в текущий день
- Сумма НДС в текущи день
- Валовая прибыль
- Суммарная выручка
- Суммарные затраты
- Суммарный НДС
- Доля валовой прибыли в выручке
- Доля суммарной валовой прибыли в суммарной выручке

[Запрос SQL 7](https://github.com/Therealsergios/DashBoards/blob/main/Scripts%20Revenue/Request7.sql)

Итоговые дашборды

[Revenue Analysis](https://github.com/Therealsergios/DashBoards/blob/main/Dashboards/Revenue%20Analysis.png)

[Revenue and Gross Profit](https://github.com/Therealsergios/DashBoards/blob/main/Dashboards/Revenue%20and%20Gross%20Profit.png)

## Retention
### Две группы пользователей привлечены разными способами - таргетированная реклама и реклама по ТВ
1. Метрика CAC по двум группам пользователей
- CAC

[Запрос SQL 1](https://github.com/Therealsergios/DashBoards/blob/main/Scripts%20Retention/Request1.sql)

2. Метрика ROI по двум группам пользователей
- ROI

[Запрос SQL 2](https://github.com/Therealsergios/DashBoards/blob/main/Scripts%20Retention/Request2.sql)

3. Средний чек заказов по двум группам пользователей
- Средний чек

[Запрос SQL 3](https://github.com/Therealsergios/DashBoards/blob/main/Scripts%20Retention/Request3.sql)

4. Метрика Retention по дням использования сервиса
- Начальная дата
- Начальный месяц
- Номер дня с начала
- Retention

[Запрос SQL 4](https://github.com/Therealsergios/DashBoards/blob/main/Scripts%20Retention/Request4.sql)

5. Метрика Retention по двум группам пользователей
- Начальная дата
- Номер дня с начала
- Retention

[Запрос SQL 5](https://github.com/Therealsergios/DashBoards/blob/main/Scripts%20Retention/Request5.sql)

6. Метрика накопительный ARPPU по двум группам пользователей
- Накопительный ARPPU

[Запрос SQL 6](https://github.com/Therealsergios/DashBoards/blob/main/Scripts%20Retention/Request6.sql)

Итоговые дашборды

[Retention Analysis](https://github.com/Therealsergios/DashBoards/blob/main/Dashboards/Retention%20Analysis.png)

[Retention by Day](https://github.com/Therealsergios/DashBoards/blob/main/Dashboards/Retention.png)