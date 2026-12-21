-- One Big Table para dashboards: todo en una fila, sin JOINs al consultar.
select
    issue_id,
    numero,
    titulo,
    url,
    tipo,
    estado,
    motivo_estado,
    usuario_login,
    usuario_tipo,
    relacion_autor,
    repositorio,
    fecha_creacion,
    year(fecha_creacion)    as anio_creacion,
    month(fecha_creacion)   as mes_creacion,
    fecha_cierre,
    dias_hasta_cierre,
    cantidad_comentarios,
    total_reacciones,
    fue_mergeado
from {{ ref('int_issues__enriquecidos') }}
