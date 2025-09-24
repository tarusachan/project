{{config(materialized='table', schema='INT', transient= false)}}

with ratings as (
    select distinct userid from {{source ('movies','S1_RATING')}}
),
tags as (
    select distinct userid from {{source ('movies','S1_TAG')}}
)
select distinct userid
from
(
    select * from ratings
    union 
    select * from tags
)