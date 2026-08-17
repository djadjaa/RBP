/*
Izdvojiti podatke o parovima studenata koji su fakultet
upisali 2012, 2015. ili 2018. godine i koji su rođeni u istom mestu
koje u svom nazivu sadrži podnisku 'evo' počevši od 6. pozicije.
Izdvojiti indekse studenata i mesto rođenja.
*/

--Izdvojiti indekse studenata i mesto rođenja.
select d1.INDEKS,d2.INDEKS,d1.MESTORODJENJA
from da.dosije d1 join da.dosije d2 on d1.MESTORODJENJA = d2.MESTORODJENJA
--Izdvojiti podatke o parovima studenata koji su fakultet
--upisali 2012, 2015. ili 2018. godine
where year(d1.DATUPISA) in (2012,2015,2018)
  and year(d2.DATUPISA) in (2012,2015,2018)
  and d1.indeks < d2.indeks --parovi
--i koji su rođeni u istom mestu
--koje u svom nazivu sadrži podnisku 'evo' počevši od 6. pozicije.
  and substring(d1.MESTORODJENJA,6,length(d1.MESTORODJENJA)) like '%evo%'
  and substring(d2.MESTORODJENJA,6,length(d2.MESTORODJENJA)) like '%evo%'
--ili mestorodjenja like '______%evo%'