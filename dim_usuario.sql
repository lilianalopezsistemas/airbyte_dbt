select distinct
    usuario_id,
    usuario_login       as login,
    usuario_tipo        as tipo_usuario,
    usuario_es_admin    as es_admin
from {{ ref('int_issues__enriquecidos') }}
where usuario_id is not null
