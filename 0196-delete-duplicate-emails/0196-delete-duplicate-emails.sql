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
delete p1
from person p1, person p2
where p1.email = p2.email and p1.id > p2.id;