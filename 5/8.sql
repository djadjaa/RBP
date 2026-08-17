select naziv,i.skgodina,max(ocena) maksimalnaocena
from da.predmet p join da.ISPIT i on p.id = i.IDPREDMETA
--where ocena <> 10
where p.ESPB <12
group by IDPREDMETA,naziv,i.skgodina --grupisemo podatke kako se ne bi ponavljali
having max(ocena) < 10; --uslovi koji se odnose na celu grupu i + primenjujemo agregatne fje (moze i <= 10)

--drugi nacin
--izdvojiti naziv predmeta, školsku godinu u kojoj je održan ispit iz istog predmeta i najveću ocenu dobijenu na ispitima iz tog predmeta u toj školskoj godini.
/*
select naziv, i.skgodina,max(ocena) maksimalnaocena
from da.PREDMET p join da.ISPIT i on p.id = i.idpredmeta
group by naziv, i.skgodina, id
*/