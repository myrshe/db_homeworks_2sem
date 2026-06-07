
create table dim_date (
      date_id serial primary key,
      full_date date not null,
      day int,
      month int,
      year int,
      quarter int,
      weekday varchar(10)
);

create table dim_customer (
      customer_id int primary key,
      first_name varchar(50),
      last_name varchar(50),
      address varchar(100),
      phone_number varchar(15)
);

create table dim_item (
      item_id int primary key,
      item_name varchar(100),
      unit_price decimal(10, 2),
      weight_kg decimal(5, 2)
);

create table dim_store (
       store_id int primary key,
       store_name varchar(100),
       store_address varchar(100),
       city varchar(50)
);

create table dim_shipping (
  shipping_id int primary key,
  shipping_time time,
  shipping_cost decimal(10, 2)
);




create table fact_sales (
    sale_id serial primary key ,
    customer_id int not null references dim_customer(customer_id),
    item_id int not null references dim_item(item_id),
    store_id int not null references dim_store(store_id),
    shipping_id int not null references dim_shipping(shipping_id),
    date_id int not null references dim_date(date_id),
    quantity int,
    unit_price decimal(10, 2),
    total_price decimal(12, 2)
);


create index idx_fact_sales_date on fact_sales(date_id);
create index idx_fact_sales_customer on fact_sales(customer_id);
create index idx_fact_sales_store on fact_sales(store_id);
