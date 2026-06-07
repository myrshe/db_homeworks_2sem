create index concurrently if not exists index_customer_week_feb
on customer_order(order_date)
where order_date >= '2023-02-01' and order_date <= '2023-02-28';

explain analyse
select order_id, order_date
from customer_order
where order_date = '2023-02-16';


/*Bitmap Heap Scan on customer_order  (cost=4.39..57.90 rows=31 width=8) (actual time=0.040..0.111 rows=31 loops=1)
  Recheck Cond: (order_date = '2023-02-16'::date)
  Heap Blocks: exact=24
  ->  Bitmap Index Scan on index_customer_week_feb  (cost=0.00..4.38 rows=31 width=0) (actual time=0.027..0.027 rows=31 loops=1)
        Index Cond: (order_date = '2023-02-16'::date)
Planning Time: 7.251 ms
Execution Time: 1.060 ms
*/
-- https://explain.tensor.ru/archive/explain/77372c8bbee006e800b7e686bf62ad4b:0:2025-05-12


create index concurrently if not exists index_customer_lower_lastname
on customer(LOWER(last_name));

explain analyse
select *
from customer
where LOWER(last_name) = 'lastname1';
-- https://explain.tensor.ru/archive/explain/8d9ea4bef387dadcd9d4e745646df942:0:2025-05-12
/*Bitmap Heap Scan on customer  (cost=4.29..8.85 rows=2 width=51) (actual time=0.042..0.043 rows=1 loops=1)
  Recheck Cond: (lower((last_name)::text) = 'lastname1'::text)
  Heap Blocks: exact=1
  ->  Bitmap Index Scan on index_customer_lower_lastname  (cost=0.00..4.29 rows=2 width=0) (actual time=0.034..0.034 rows=1 loops=1)
        Index Cond: (lower((last_name)::text) = 'lastname1'::text)
Planning Time: 1.843 ms
Execution Time: 0.083 ms
*/

create index concurrently if not exists index_customer_order_customer_id
    on customer_order(customer_id) include (order_date, shipping_id);
explain analyse
select order_date, shipping_id
from customer_order
where customer_id = 42;

/*Index Only Scan using index_customer_order_customer_id on customer_order  (cost=0.29..4.30 rows=1 width=8) (actual time=0.027..0.028 rows=0 loops=1)
  Index Cond: (customer_id = 42)
  Heap Fetches: 0
Planning Time: 2.478 ms
Execution Time: 0.052 ms
*/

-- https://explain.tensor.ru/archive/explain/2b85b8159574aa964c8a09f7debb602f:0:2025-05-12