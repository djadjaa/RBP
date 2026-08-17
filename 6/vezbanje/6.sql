/*
Za svaki predmet koji je položio bar jedan student,
izdvojiti naziv predmeta i indeks najboljeg studenta sa tog predmeta.
Za određivanje najboljeg studenta koristiti broj bodova sa kojima je ispit položen.
*/

--za određivanje najboljeg studenta koristiti broj bodova sa kojima je ispit položen.
with najbolji as (select p.NAZIV,i.INDEKS,i.POENI
                  from da.PREDMET p join da.ISPIT i on p.id = i.IDPREDMETA
                  where i.status = 'o'
                  and i.ocena > 5
                    --Za svaki predmet koji je položio bar jedan student
                  and not exists(select *
                                 from da.ispit as i2
                                 where i2.IDPREDMETA=i.IDPREDMETA and i2.POENI > i.POENI))
--izdvojiti naziv predmeta i indeks najboljeg studenta sa tog predmeta.
select n.NAZIV,n.INDEKS,n.poeni
from najbolji n