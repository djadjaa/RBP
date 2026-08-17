--Naći broj ispitnih rokova u kojima su studenti položili bar 2 različita predmeta.

/*
with pomocna as (select indeks, oznakaroka, skgodina, count(*) brpolozenih
                    from da.ispit
                    where ocena>5 and status='o'
                    group by indeks,oznakaroka,skgodina
                    having count(*) >= 2)
select count(distinct (OZNAKAROKA||' '||SKGODINA)) --radimo concat jer distinct radi sa jednim atributom
from pomocna
*/

with pomocna as (
    select INDEKS,OZNAKAROKA,SKGODINA, count(*) brpolozenih
    from da.ISPIT
    where ocena>5 and status='o'
    group by INDEKS, OZNAKAROKA, SKGODINA
)
select count(distinct(oznakaroka || ' ' || skgodina))
from pomocna
where brpolozenih>=2;