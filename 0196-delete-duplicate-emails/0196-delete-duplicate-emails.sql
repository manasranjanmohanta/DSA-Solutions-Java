# Write your MySQL query statement below
with emails as (
    select id,
    email,
    rank() over (
        partition by email
        order by id
    ) as email_rank
    from person
)

delete 
from person
where id in (
    select id
    from emails
    where email_rank > 1
);