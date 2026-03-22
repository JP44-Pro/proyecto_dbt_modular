select
    id_cliente,
    {{ limpiar_texto('nombre') }} as nombre,
    {{ limpiar_texto('ciudad') }} as ciudad
from {{ ref('clientes') }}