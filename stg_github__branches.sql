-- Staging de ramas de GitHub.
with origen as (
    select * from {{ source('github', 'github_branches') }}
)

select
    name                        as rama,
    commit->>'$.sha'            as ultimo_commit_sha,
    _airbyte_extracted_at       as extraido_en
from origen
