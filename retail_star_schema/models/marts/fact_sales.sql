with sales as (
    select * from {{ ref('stg_sales') }}
),
active_customers as (
    select * from {{ ref('dim_customer') }}
    where is_current = true
)

select
    s.sale_id,
    c.customer_sk,
    s.customer_id,
    s.product_sku,
    s.order_status,
    s.quantity,
    s.unit_price,
    s.line_total,
    s.sale_date
from sales s
left join active_customers c
    on s.customer_id = c.customer_id