-- Staging de issues y pull requests de GitHub: renombra, tipa y aplana el JSON del autor.
with origen as (
    select * from {{ source('github', 'github_issues') }}
)

select
    id                                              as issue_id,
    number                                          as numero,
    title                                           as titulo,
    state                                           as estado,
    state_reason                                    as motivo_estado,
    pull_request is not null                        as es_pull_request,
    pull_request->>'$.merged_at' is not null        as fue_mergeado,
    cast("user"->>'$.id' as bigint)                 as usuario_id,
    "user"->>'$.login'                              as usuario_login,
    "user"->>'$.type'                               as usuario_tipo,
    cast("user"->>'$.site_admin' as boolean)        as usuario_es_admin,
    author_association                              as relacion_autor,
    repository                                      as repositorio,
    comments                                        as cantidad_comentarios,
    cast(reactions->>'$.total_count' as integer)    as total_reacciones,
    created_at                                      as creado_en,
    closed_at                                       as cerrado_en,
    updated_at                                      as actualizado_en,
    html_url                                        as url,
    _airbyte_extracted_at                           as extraido_en
from origen
