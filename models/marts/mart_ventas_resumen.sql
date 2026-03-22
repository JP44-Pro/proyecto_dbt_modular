select
    c.id_cliente,
    c.nombre,
    c.ciudad,
    count(v.id_venta) as total_ventas,
    sum(v.monto) as monto_total,
    avg(v.monto) as monto_promedio
from {{ ref('stg_clientes') }} c
left join {{ ref('stg_ventas') }} v
    on c.id_cliente = v.id_cliente
group by 1, 2, 3