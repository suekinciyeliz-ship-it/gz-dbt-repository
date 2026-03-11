select
    s.id,
    s.product_id,
    p.product_name,
    s.quantity,
    sh.ship_date
from {{ source('raw', 'sales') }} s
left join {{ source('raw', 'product') }} p
    on s.product_id = p.id
left join {{ source('raw', 'ship') }} sh
    on s.id = sh.sale_id
