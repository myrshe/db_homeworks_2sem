
update dim_item
set unit_price = unit_price * 1.1
where item_name like 'item 2%';


update dim_shipping
set shipping_cost = shipping_cost * 0.9
where shipping_cost > 50;

update dim_store
set city = 'москва'
where store_id = 1;


