select
    i.issue_id,
    i.numero,
    i.usuario_id,
    r.repositorio_id,
    t.tipo_id,
    i.fecha_creacion,
    i.fecha_cierre,
    i.estado,
    i.cantidad_comentarios,
    i.total_reacciones,
    case when i.es_cerrado then 1 else 0 end      as es_cerrado,
    i.dias_hasta_cierre,
    case when i.fue_mergeado then 1 else 0 end    as fue_mergeado
from {{ ref('int_issues__enriquecidos') }} i
join {{ ref('dim_repositorio') }} r on r.nombre_completo = i.repositorio
join {{ ref('dim_tipo') }} t on t.tipo = i.tipo
