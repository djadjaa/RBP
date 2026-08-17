/**
  Za studenta koji ima ocenu 8 ili 9 izračunati iz koliko ispita je dobio ocenu 8 i iz koliko ispita je dobio ocenu 9.
  Izdvojiti indeks studenta, broj ispita iz kojih je student dobio ocenu 8 i broj ispita iz kojih je student dobio ocenu 9.
 */

 /*
1)
 select indeks, count(case when ocena=8 then 1 else null end) osmice, count(case when ocena=9 then 1 else null end) devetke
 from da.ISPIT i
 where ocena=8 or ocena=9 and status = 'o'
 group by indeks

 drugi nacin: dopuna preko having by count/sum
 */

/*
with osmicedevetke (indeksstudenta,brosmica,brdevetki) as ( select indeks, count(*), 0 --prva kolona osmice druga devetke
                        from da.ISPIT
                        where ocena=8 and status='o'
                        group by indeks

                        union all --zelimo duplikate

                        select indeks, 0,count(*)
                        from da.ISPIT
                        where ocena=9 and status = 'o'
                        group by indeks
                        )
select indeksstudenta,sum(brosmica),sum(brdevetki)
from osmicedevetke
group by indeksstudenta

*/

with osmice (indeksstudenta,brosmica) as ( select indeks,count(*)
                 from da.ISPIT
                 where OCENA=8 and status='o'
                 group by indeks),
    devetke (indeksstudenta,brdevetki) as ( select indeks,count(*)
                 from da.ISPIT
                 where OCENA=9 and status='o'
                 group by indeks )
select coalesce(o.indeksstudenta,d.indeksstudenta),coalesce(o.brosmica,0),coalesce(d.brdevetki,0)
from osmice o full join devetke d on o.indeksstudenta=d.indeksstudenta