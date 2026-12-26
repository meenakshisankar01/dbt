{% set my_dict = {
    'word': 'data',
    'part_of_speech': 'noun',
    'definition': 'the building block of life'
} %}

{{ my_dict['word'] }}

{{ my_dict['word'] }} {{'{' ~ my_dict['part_of_speech'] ~ '}'}}: defined as "{{ my_dict['definition'] }}"