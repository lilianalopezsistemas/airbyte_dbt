# airbyte_dbt — Tarea Clase 5

Proyecto dbt que transforma en MotherDuck los datos cargados con Airbyte en la Clase 3
(GitHub `octocat/Hello-World` y PokeAPI), en tres capas: staging, intermediate y marts.

**Materia:** Introducción a la Integración de Datos · Maestría en Inteligencia Artificial y Análisis de Datos, Cohorte 2026
**Autora:** Lic. Liliana López

## Estructura

```
models/
├── staging/                      (vistas, esquema dbt_staging)
│   ├── _sources.yml              sources github y pokeapi (my_db.main)
│   ├── _stg_models.yml           documentación y tests
│   ├── stg_github__issues.sql
│   ├── stg_github__commits.sql
│   ├── stg_github__branches.sql
│   └── stg_pokeapi__pokemon.sql
├── intermediate/                 (vistas, esquema dbt_intermediate)
│   ├── _int_models.yml
│   └── int_issues__enriquecidos.sql
└── marts/                        (tablas, esquema dbt_marts)
    ├── _marts_models.yml
    ├── fct_issues.sql            Star Schema: tabla de hechos
    ├── dim_usuario.sql
    ├── dim_repositorio.sql
    ├── dim_tipo.sql
    ├── dim_fecha.sql
    └── obt_issues.sql            OBT para dashboards
```

| Capa | Modelos | Materialización |
| --- | --- | --- |
| Sources | `github` (issues, commits, branches), `pokeapi` (pokemon) | Tablas de Airbyte en `my_db.main` |
| Staging | 4 modelos, uno o más por source | view |
| Intermediate | `int_issues__enriquecidos` | view |
| Marts | `fct_issues` + 4 dimensiones (Star Schema) y `obt_issues` (OBT) | table |

## Cómo ejecutarlo (Windows / PowerShell)

1. Instalar dbt con el adaptador de DuckDB/MotherDuck:
   ```
   pip install dbt-duckdb
   ```
2. Definir el token de MotherDuck (Read/Write) como variable de entorno. No se guarda en el repositorio:
   ```
   $env:MOTHERDUCK_TOKEN = "pegar_aqui_el_token"
   ```
3. Desde la carpeta del proyecto:
   ```
   dbt debug        # verifica la conexión
   dbt build        # crea los modelos y ejecuta los tests
   dbt docs generate
   dbt docs serve   # abre la documentación y el DAG en http://localhost:8080
   ```

`profiles.yml` está en la carpeta del proyecto y se conecta a `md:my_db`.

## DAG (dbt docs)

Linaje generado con `dbt docs generate` y `dbt docs serve`: 4 sources de Airbyte → 4 modelos staging → 1 intermediate → 6 marts (Star Schema + OBT).

![DAG del proyecto dbt](docs/dag_dbt.png)

Resultado de `dbt build` sobre MotherDuck: `PASS=44 WARN=0 ERROR=0` (11 modelos y 33 tests); `fct_issues` con 11.103 filas.
