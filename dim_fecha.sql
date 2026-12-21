-- Un dia por fila desde el primer issue hasta hoy.
with limites as (
    select min(fecha_creacion) as ini, current_date as fin
    from {{ ref('int_issues__enriquecidos') }}
),
dias as (
    select cast(unnest(generate_series(cast(ini as timestamp),
                                       cast(fin as timestamp),
                                       interval 1 day)) as date) as fecha
    from limites
)

select
    fecha,
    year(fecha)                 as anio,
    quarter(fecha)              as trimestre,
    month(fecha)                as mes,
    strftime(fecha, '%Y-%m')    as anio_mes,
    dayname(fecha)              as dia_semana,
    isodow(fecha) >= 6          as es_fin_de_semana
from dias
