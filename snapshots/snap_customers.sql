{% snapshot snap_customers %}
    {{
        config(
            target_schema='analytics',
            unique_key='customer_id',
            strategy='timestamp',
            updated_at='updated_at'
        )
    }}

    SELECT
        customer_id,
        customer_name,
        country,
        CURRENT_TIMESTAMP() AS updated_at
    FROM {{ ref('stg_customers') }}

{% endsnapshot %}
