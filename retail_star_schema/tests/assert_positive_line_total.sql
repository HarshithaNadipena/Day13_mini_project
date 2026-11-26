select
    sale_id,
    quantity,
    unit_price,
    line_total
from {{ ref('fact_sales') }}
where quantity <= 0
   or unit_price < 0
   or abs(line_total - (quantity * unit_price)) > 0.01