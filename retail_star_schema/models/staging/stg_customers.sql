with source as (
    select * from {{ source('retail_raw', 'raw_customers') }}
)

select
    cast(customer_id as integer) as customer_id,
    trim(customer_name) as customer_name,
    lower(trim(tier)) as customer_tier,
    upper(trim(country)) as country_code,
    cast(updated_at as date) as updated_at
from source
where customer_id is not null
