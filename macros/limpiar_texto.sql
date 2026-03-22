{% macro limpiar_texto(columna) %}
    upper(trim({{ columna }}))
{% endmacro %}