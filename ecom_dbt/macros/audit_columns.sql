{% macro audit_columns() %}

        CURRENT_TIMESTAMP() AS ELT_DT_INSERT,
        CURRENT_TIMESTAMP() AS ELT_DT_UPDATE

{% endmacro %}