with netflix_clean as (
    select * from {{ ref('stg_netflix_titles') }}
),

by_type as (
    select
        type,
        count(*) as total_count,
        count(distinct content_rating) as unique_ratings,
        min(release_year) as earliest_year,
        max(release_year) as latest_year,
        round(avg(cast(release_year as float)), 2) as avg_release_year
    from netflix_clean
    group by type
)

select * from by_type