{% macro generate_schema_name(custom_schema_name, node) %}
{# Generate schema name based on environment #}
    {% if custom_schema_name is none %}
        {{ target.schema }}
    {% elif target.name == 'prod' %}
        {{ custom_schema_name }}
    {% elif target.name == 'dev' %}
        DEV_{{ custom_schema_name }}
    {% else %}
        {{ target.schema }}_{{ custom_schema_name }}
    {% endif %}

{% endmacro %}