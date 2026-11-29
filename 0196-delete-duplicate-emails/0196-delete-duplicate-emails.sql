# Write your MySQL query statement below
-- with emails as (
--     select id,
--     email,
--     rank() over (
--         partition by email
--         order by id
--     ) as email_rank
--     from person
-- )

-- delete 
-- from person
-- where id in (
--     select id
--     from emails
--     where email_rank > 1
-- );

-- 
with email as (
    select id,
    email,
    row_number() over(
        partition by email
        order by id
    ) as row_num
    from person
)
delete 
from person
where id in (
    select id
    from email
    where row_num > 1
);