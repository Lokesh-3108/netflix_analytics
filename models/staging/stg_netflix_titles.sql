select
    show_id,
    title,
    type,
    release_year,
    duration,
    description,
    case 
        when rating is null then 'UNRATED'
        else rating 
    end as content_rating
from {{ ref('netflix_titles') }}