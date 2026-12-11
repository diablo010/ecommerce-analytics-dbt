{% macro generate_src_yaml() %}

    {{ codegen.generate_source(
        database_name= "UTIL_DB",
        schema_name= "RAW",
        name= "sales_raw",
        generate_columns= true,
        include_descriptions= true,
        include_data_types= true,
        include_database= true,
        include_schema= true
    ) }}

{% endmacro %}
