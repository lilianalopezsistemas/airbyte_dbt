-- Staging de PokeAPI: atributos principales del Pokemon y su tipo principal.
with origen as (
    select * from {{ source('pokeapi', 'pokeapi_pokemon') }}
)

select
    id                                  as pokemon_id,
    name                                as nombre,
    height                              as altura,
    weight                              as peso,
    base_experience                     as experiencia_base,
    types->>'$[0].type.name'            as tipo_principal,
    _airbyte_extracted_at               as extraido_en
from origen
