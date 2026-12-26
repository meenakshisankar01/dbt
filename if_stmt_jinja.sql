{% for i in range(26) %}
    select {{ i }} as number {% if not loop.last %} union all {% endif %}
{% endfor %}