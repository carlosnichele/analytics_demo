select
    date_day
from {{ ref('stg_sales') }}
group by date_day
