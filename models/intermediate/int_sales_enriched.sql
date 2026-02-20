select
    s.sale_id,
    s.customer_id,
    s.product_id,
    s.quantity,
    s.total_amount,
    s.sale_date,
    c.first_name,
    c.last_name,
    p.name as product_name,
    p.category
from {{ ref('stg_sales') }} s
left join {{ ref('stg_customers') }} c on s.customer_id = c.customer_id
left join {{ ref('stg_products') }} p on s.product_id = p.product_id
