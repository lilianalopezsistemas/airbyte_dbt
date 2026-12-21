select
    row_number() over (order by repositorio)    as repositorio_id,
    repositorio                                 as nombre_completo,
    split_part(repositorio, '/', 1)             as propietario,
    split_part(repositorio, '/', 2)             as repositorio,
    'https://github.com/' || repositorio        as url
from (select distinct repositorio from {{ ref('int_issues__enriquecidos') }})
