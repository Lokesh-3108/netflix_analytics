with netflix_clean as (
    select * from {{ ref('stg_netflix_titles') }}
)

select
    count(*) as total_titles,
    count(distinct type) as content_types,
    count(distinct content_rating) as unique_ratings,
    min(release_year) as oldest_content,
    max(release_year) as newest_content,
    round(sum(case when type = 'Movie' then 1 else 0 end) * 100.0 / count(*), 2) as pct_movies,
    round(sum(case when type = 'TV Show' then 1 else 0 end) * 100.0 / count(*), 2) as pct_tv_shows
from netflix_clean