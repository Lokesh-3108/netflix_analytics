with netflix_clean as (
    select * from {{ ref('stg_netflix_titles') }}
),

yearly_trends as (
    select
        release_year,
        type,
        count(*) as content_added,
        count(distinct content_rating) as unique_ratings
    from netflix_clean
    where release_year is not null
    group by release_year, type
)

select * from yearly_trends
order by release_year desc