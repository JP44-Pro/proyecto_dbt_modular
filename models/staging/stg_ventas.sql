select
    id_venta,
    id_cliente,
    cast(fecha as date) as fecha,
    cast(monto as numeric(10,2)) as monto
from {{ ref('ventas') }}