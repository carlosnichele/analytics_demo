select
    id as sale_id,
    customer_id,
    product_id,
    quantity,
    total_amount,
    sale_date
from {{ source('raw', 'sales') }}
