select
    row_number() over (order by customer_id, dbt_valid_from) as customer_sk,
    customer_id,
    customer_name,
    customer_tier,
    country_code,
    cast(dbt_valid_from as timestamp) as valid_from,
    cast(dbt_valid_to as timestamp) as valid_to,
    case when dbt_valid_to is null then true else false end as is_current
from {{ ref('snap_customers') }}