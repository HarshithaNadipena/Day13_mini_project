with source as (
    select * from {{ source('retail_raw', 'raw_sales') }}
)

select
    cast(sale_id as integer) as sale_id,
    cast(customer_id as integer) as customer_id,
    upper(trim(product_sku)) as product_sku,
    lower(trim(order_status)) as order_status,
    cast(quantity as integer) as quantity,
    cast(unit_price as decimal(10, 2)) as unit_price,
    cast(quantity * unit_price as decimal(12, 2)) as line_total,
    cast(sale_date as date) as sale_date
from source
where sale_id is not null