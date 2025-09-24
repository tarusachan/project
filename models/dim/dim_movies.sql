{{ config(materialized="table", schema="INT") }}

with src_movies as (select * from {{ source("movies", "S1_MOVIES") }})
select
    movieid,
    initcap(trim(title)) as movie_title,
    split(genres, '|') as genre_array,
    genres
from src_movies
