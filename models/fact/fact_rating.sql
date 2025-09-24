{{config(
    materialized='incremental',
    on_schema_change='fail',
    schema='INT'
)}}

WITH cteratings  as (
    select * from {{source('movies','S1_RATING')}}
)

select USERID,
MOVIEID,
RATING,
cteratings.TIMESTAMP as rating_timestamp
from cteratings
where rating is not null

{%if is_incremental()%}
    and rating_timestamp>max(select max(rating_timestamp) from {{this}})
{% endif %}