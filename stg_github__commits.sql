-- Staging de commits de GitHub: extrae autor, fecha y mensaje del JSON commit.
with origen as (
    select * from {{ source('github', 'github_commits') }}
)

select
    sha                                                     as commit_sha,
    commit->>'$.author.name'                                as autor_nombre,
    commit->>'$.author.email'                               as autor_email,
    cast(commit->>'$.author.date' as timestamp)             as fecha_commit,
    commit->>'$.message'                                    as mensaje,
    _airbyte_extracted_at                                   as extraido_en
from origen
