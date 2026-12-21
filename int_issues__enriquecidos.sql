-- Intermediate: agrega a cada issue las metricas de negocio que usan los marts.
with issues as (
    select * from {{ ref('stg_github__issues') }}
)

select
    issue_id,
    numero,
    titulo,
    case when es_pull_request then 'Pull request' else 'Issue' end   as tipo,
    estado,
    motivo_estado,
    estado = 'closed'                                                 as es_cerrado,
    fue_mergeado,
    usuario_id,
    usuario_login,
    usuario_tipo,
    usuario_es_admin,
    relacion_autor,
    repositorio,
    cantidad_comentarios,
    total_reacciones,
    cast(creado_en as date)                                           as fecha_creacion,
    cast(cerrado_en as date)                                          as fecha_cierre,
    date_diff('day', creado_en, cerrado_en)                           as dias_hasta_cierre,
    url
from issues
