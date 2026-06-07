/**
  @author myrshe
 */

insert into customer (first_name, last_name, address, phone_number)
select
    'firstname' || i,
    'lastname' || i,
    'address ' || i,
    '+7' || lpad((random() * 9999999999)::bigint::text, 10, '0')
from generate_series(1, 500) as i;

insert into item (item_name, unit_price, weight_kg)
select
    'item ' || i,
    (random() * 1000)::numeric(10, 2),
        (random() * 10)::numeric(5, 2)
from generate_series(1, 50) as i;

insert into store (store_name, store_address, city)
select
    concat('store_', floor(random() * 100)),
    concat('Pushkin street, ', floor(random() * 100)),
    (array['kazan', 'izhevsk', 'derbishki', 'nizhnikamsk', 'orenburg', 'nakhodka'])[floor(random() * 6) + 1] as city
from generate_series(1, 600);

insert into shipping (shipping_time, shipping_cost)
select
    (timestamp '2023-01-01 00:00:00' + random() * (timestamp '2023-12-31 23:59:59' - timestamp '2023-01-01 00:00:00'))::time,
        (random() * 100)::numeric(10, 2)
from generate_series(1, 10000);


insert into customer_order (order_date, customer_id, store_id, shipping_id)
select
    date '2023-01-01' + floor(random() * 365)::int,  -- случайная дата в 2023 году
    (select customer_id from customer order by random() limit 1),
    (select store_id from store order by random() limit 1),
    (select shipping_id from shipping order by random() limit 1)
from generate_series(1, 10000);


insert into order_item (order_id, item_id, quantity)
select
    o.order_id,
    i.item_id,
    floor(random() * 10 + 1)::int  -- количество от 1 до 10
from (
         select order_id from customer_order order by random() limit 10000
     ) o
         join lateral (
    select item_id from item order by random() limit (1 + floor(random() * 3))  -- 1–3 товара на заказ
    ) i on true
limit 10000;




insert into customer (first_name, last_name, address, phone_number)
select
    'firstname' || i,
    'lastname' || i,
    'address ' || i,
    '+7' || lpad((random() * 9999999999)::bigint::text, 10, '0')
from generate_series(1, 10000) as i;

insert into item (item_name, unit_price, weight_kg)
select
    'item ' || i,
    (random() * 1000)::numeric(10, 2),
    (random() * 10)::numeric(5, 2)
from generate_series(1, 50) as i;

insert into store (store_name, store_address, city)
select
    concat('store_', floor(random() * 100)),
    concat('Pushkin street, ', floor(random() * 100)),
    (array['kazan', 'izhevsk', 'derbishki', 'nizhnikamsk', 'orenburg', 'nakhodka'])[floor(random() * 6) + 1] as city
from generate_series(1, 10000);


insert into shipping (shipping_time, shipping_cost)
select
    (timestamp '2023-01-01 00:00:00' + random() * (timestamp '2023-12-31 23:59:59' - timestamp '2023-01-01 00:00:00'))::time,
    (random() * 100)::numeric(10, 2)
from generate_series(1, 20) as i;


insert into customer_order (order_date, customer_id, store_id, shipping_id)
select
    (timestamp '2023-01-01 00:00:00' + random() * (timestamp '2023-12-31 23:59:59' - timestamp '2023-01-01 00:00:00'))::date,
    (random() * 499 + 1)::int,
    (random() * 499 + 1)::int,
    (random() * 499 + 1)::int
from generate_series(1, 500) as i;

insert into order_item (order_id, item_id, quantity)
select
    (random() * 499 + 1)::int,
    (random() * 499 + 1)::int,
    (random() * 499 + 1)::int
from generate_series(1, 500) as i;