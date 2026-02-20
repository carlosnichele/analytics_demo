select
    sale_id,
    customer_id,
    product_id,
    quantity,
    total_amount,
    sale_date
from {{ ref('int_sales_enriched') }}
