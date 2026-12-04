select * from denormalized;

load data
infile "/home/goktug/Downloads/denormalized.csv"
into table denormalized 
columns terminated by ";";
show variables like "secure_file_priv";

select * from denormalized;
select distinct movie_id , title , ranking , rating , year , votes , duration , oscars , budget
from denormalized; 

insert into movies
select distinct movie_id , title , ranking , rating , year , votes , duration , oscars , budget
from denormalized; 

select * from movies;
