{% macro snowflake__data_type_format_source(column) %}

    {{ return(column.data_type | lower) }}

{% endmacro %}

{% macro snowflake__data_type_format_model(column) %}
    {{ return(column.data_type | lower) }}
{% endmacro %}