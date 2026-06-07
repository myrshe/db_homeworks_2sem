insert into dim_customer (customer_id, first_name, last_name, address, phone_number)
select
    customer_id,
    first_name,
    last_name,
    address,
    phone_number
from customer;


insert into dim_item (item_id, item_name, unit_price, weight_kg)
select
    item_id,
    item_name,
    unit_price,
    weight_kg
from item;


insert into dim_store (store_id, store_name, store_address, city)
select
    store_id,
    store_name,
    store_address,
    city
from store;

insert into dim_shipping (shipping_id, shipping_time, shipping_cost)
select
    shipping_id,
    shipping_time,
    shipping_cost
from shipping;


insert into dim_date (date_id, full_date, day, month, year, quarter, weekday)
select
    row_number() over (order by order_date) as date_id,
    order_date as full_date,
    extract(day from order_date)::int as day,
    extract(month from order_date)::int as month,
    extract(year from order_date)::int as year,
    extract(quarter from order_date)::int as quarter,
    to_char(order_date, 'Day') as weekday
from customer_order
on conflict (date_id) do nothing;

insert into fact_sales (sale_id, customer_id, item_id, store_id, shipping_id, date_id, quantity, unit_price, total_price)
select
    co.order_id as sale_id,
    co.customer_id,
    oi.item_id,
    co.store_id,
    co.shipping_id,
    (select date_id from dim_date where full_date = co.order_date) as date_id,
    oi.quantity,
    i.unit_price,
    oi.quantity * i.unit_price as total_price
from customer_order co
         join order_item oi on co.order_id = oi.order_id
         join item i on oi.item_id = i.item_id
on conflict (sale_id) do nothing;

