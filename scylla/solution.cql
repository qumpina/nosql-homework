create keyspace posts_ks
            with replication = {'class':'SimpleStrategy', 'replication_factor': 1};

use posts_ks;


create table if not exists posts_by_users
(
    post_id    uuid,
    user_id    uuid,
    topic_id   int,
    content    text,
    created_at timestamp,
    username   text,
    primary key (user_id, created_at, post_id)
) with clustering order by (created_at desc, post_id desc);

create table if not exists user_by_post
(
    post_id    uuid,
    user_id    uuid,
    topic_id   int,
    content    text,
    created_at timestamp,
    username   text,
    post_date  timestamp,
    primary key ((post_date, topic_id), created_at, post_id)
) with clustering order by (created_at desc,  post_id desc); -- убрал user_id т.к. строки и так будут уникальны благодаря post_id


select post_id, content, created_at
from posts_by_users
where user_id = 11111111-1111-1111-1111-111111111111
order by created_at desc;

select post_id, content, created_at, username
from posts_by_users
where user_id = 11111111-1111-1111-1111-111111111111
limit 1;

select post_id, content, created_at
from posts_by_users
where created_at >= '2026-03-03'
  and user_id = 11111111-1111-1111-1111-111111111111;


select user_id, username, post_id, created_at
from user_by_post
where post_date = '2026-03-14'
  and topic_id = 1;
