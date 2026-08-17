/*
Za svaki predmet izdvojiti naziv, prosečnu ocenu dobijenu na položenim ispitima,
broj studenata koji su položili ispit iz tog predmeta i
najveću ocenu dobijenu na položenim ispitima iz tog predmeta.
*/

select p.NAZIV,
       dec(round(avg(case when ocena>5 and STATUS='o' then ocena*1.0 else null end),2),4,2) prosek,
       count(case when ocena>5 and status='o' then 1 else 0 end) brpolozenih,
       max(ocena)
from da.PREDMET p join da.ISPIT i on p.id = i.IDPREDMETA
    join da.DOSIJE d on i.INDEKS = d.INDEKS
group by p.NAZIV;

--drugi nacin
select p.naziv,
       decimal(avg(i.ocena+0.0),4,2) as "prosecna ocena",
       count(distinct i.indeks) polozili,
       max(i.ocena) maxocena
from da.ispit i join da.predmet p on i.IDPREDMETA = p.id and i.ocena>5 and i.STATUS='o'
group by p.naziv