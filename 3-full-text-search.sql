create table articles (
id            serial primary key ,
title         text,
content       text,
tsvector_col  TSVECTOR
);
insert into articles (title, content)
values
    ('база данных', 'совокупность данных, хранимых в соответствии со схемой данных'),
    ('машинное обучение', 'класс методов искусственного интеллекта, характерной чертой которых является не прямое решение задачи, а обучение за счёт применения решений множества сходных задач.'),
    ('фронтенд', 'создание структуры гипертекстового документа на основе HTML-разметки'),
    ('бекенд', 'это внутренняя часть продукта, которая находится на сервере и скрыта от пользователей.');

update articles set tsvector_col = to_tsvector('russian', coalesce(title, '') || ' ' || coalesce(content, ''));

create index index_articles_fulltext
on articles using gin (tsvector_col);

select id, title, content
from articles
where tsvector_col @@ to_tsquery('russian', 'машинное & обучение');

select id, title, content
from articles
where tsvector_col @@ to_tsquery('russian', 'основ* | разметк*');
