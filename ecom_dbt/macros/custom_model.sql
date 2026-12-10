{% macro custom_model(
    model_name,
    upstream_name,
    materialized,
    layer,
    source_type,
    source_name,
    incremental_strategy,
    unique_key=[]     
) %}

{{ log("source_name = " ~ source_name, info=True) }}
{{ log("upstream_name = " ~ upstream_name, info=True) }}

-- For macro arguments, once you pass a key=value parameter (e.g. unique_key=[]),
-- all subsequent arguments should also be specified in key=value format.

    {% set keys = unique_key | tojson %}

    {% set config_block %}

    {{ '{{' }} config(
        materialized='{{ materialized }}',
        {% if materialized == 'incremental' %}
        incremental_strategy='{{ incremental_strategy }}',
        unique_key={{ keys }},
        {% endif %}
        on_schema_change='append_new_columns',
        tags=['{{ layer }}', '{{ model_name }}']
    ) {{ '}}' }}

    {% endset %}

    {{ log(config_block, info=True) }}

    {% if source_type == 'source' %}
        {% if source_name is none or upstream_name is none %}
            {{ exceptions.raise_compiler_error(
                "source_name and upstream_name are required when source_type is source"
            ) }}
        {% endif %}

        {% set generated_sql = codegen.generate_base_model(
            source_name=source_name,
            table_name=upstream_name
        ) %}

    {% elif source_type == 'ref' %}
        {% if upstream_name is none %}
            {{ exceptions.raise_compiler_error(
                "upstream_name is required when source_type is ref"
            ) }}
        {% endif %}

        {% set upstream_relation = 
            "{{ ref('" ~ upstream_name ~ "') }}"
        %}

        {% set sql %}
        SELECT *
        FROM {{ upstream_relation | trim }}
        {% endset %}

    {{ log(sql, info=True) }}
    {% else %}
        {{ exceptions.raise_compiler_error(
            "source_type must be source or ref"
        ) }}
    {% endif %}

{% endmacro %}