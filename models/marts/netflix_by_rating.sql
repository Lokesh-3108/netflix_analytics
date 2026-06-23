with netflix_clean as (
    select * from {{ ref('stg_netflix_titles') }}
),

by_rating as (
    select
        content_rating,
        type,
        count(*) as total_count,
        min(release_year) as earliest_year,
        max(release_year) as latest_year
    from netflix_clean
    group by content_rating, type
)

select * from by_rating
order by total_count desc