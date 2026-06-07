create table articles (
id serial primary key ,
title text,
content text,
tsvector_col tsvector);

create table article_attributes (
id serial primary key ,
article_id int references articles(id) on delete cascade ,
attr_name text not null ,
attr_value text);

create indec index_articles on articles using gin (tsvector_col);


