create database task1

go
create schema taskschema
go



create table actor (

act_id int primary key,
act_fname varchar(20),
act_lname varchar(20),
act_gender varchar (1)

)

create table director (
dir_id int primary key,
dir_fname char(20),
dir_lname char(20),

)

create table movie(

mov_id int primary key,
mov_title varchar(50),
mov_year int,
mov_time int,
mov_lang varchar(50),
mov_dt_rel date,
mov_rel_country varchar(50)

)

create table movie_cast (
act_id int references actor(act_id) ,
mov_id int references movie(mov_id),
mrole varchar (30)
primary key (mov_id,act_id)
)

create table genres(

gen_id int primary key ,
gen_title varchar(20)

)

create table movie_genres (

mov_id int references movie(mov_id),
gen_id int references genres(gen_id),
primary key (gen_id,mov_id)

)

create table rating(

mov_id int references movie(mov_id),
rev_id  int primary key ,
rev_stars int ,
num_o_rating int ,

)

create table reviewer (

dir_id int references director(dir_id),
 mov_id int references movie(mov_id),
 primary key (dir_id,mov_id)

)
