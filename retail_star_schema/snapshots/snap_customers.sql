{% snapshot snap_customers %}

{{
    config(
      target_schema='snapshots',
      unique_key='customer_id',
      strategy='check',
      check_cols=['customer_tier', 'country_code', 'customer_name']
    )
}}

select
    customer_id,
    customer_name,
    customer_tier,
    country_code,
    updated_at
from {{ ref('stg_customers') }}

{% endsnapshot %}