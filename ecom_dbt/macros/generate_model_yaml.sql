{% macro generate_model_yaml() %}

        {% set fact_models = codegen.get_models(
        directory='marts/fact',
        prefix='f_'
    ) %}

    {% set dim_models = codegen.get_models(
        directory='marts/dim',
        prefix='d_'
    ) %}

    {% set models_to_generate = fact_models + dim_models %}

    {{ codegen.generate_model_yaml(
        model_names=models_to_generate
    ) }}

{% endmacro %}

-- codegen directory expects single arg