select
        fs.quantity,
        fs.unit_price,
        fs.total_price,

        dc.first_name as customer_first_name,
        dc.last_name as customer_last_name,
        dc.phone_number as customer_phone,
        dc.address as customer_address,

        ds.store_name,
        ds.city as store_city,

        di.item_name,
        di.weight_kg,

        dsh.shipping_time,
        dsh.shipping_cost,

        dd.full_date as sale_date,
        dd.weekday
from fact_sales fs
         join dim_customer dc on fs.customer_id = dc.customer_id
         join dim_store ds on fs.store_id = ds.store_id
         join dim_item di on fs.item_id = di.item_id
         join dim_shipping dsh on fs.shipping_id = dsh.shipping_id
         join dim_date dd on fs.date_id = dd.date_id;
