with dedup_query as (
select *,
row_number() over(partition by id order by update_at desc) as dedup
 from {{ source('source','items') }}
)
select * from dedup_query
where dedup=1