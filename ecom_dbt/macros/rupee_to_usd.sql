{% macro rupee_to_usd(rupee_amount) %}
    ROUND({{ rupee_amount }} * 0.011, 2)
{% endmacro %}