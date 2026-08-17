/*
Izdvojiti podatke o ispitima za koje važi da je broj dobijenih
bodova na ispitu 6 puta veći od broja bodova koje nosi predmet
koji je polagan na ispitu.
Izdvojiti indeks, ime i prezime studenta koji je polagao ispit,
naziv polaganog predmeta, bodove polaganog predmeta, naziv ispitnog
roka u kome je polagan ispit i dobijenu ocenu.
*/

--Izdvojiti indeks, ime i prezime studenta koji je polagao ispit,
--naziv polaganog predmeta, bodove polaganog predmeta, naziv ispitnog
--roka u kome je polagan ispit i dobijenu ocenu.
select d.INDEKS,d.ime,d.PREZIME,p.naziv,p.espb,ir.naziv,i.ocena,i.poeni
from da.ISPITNIROK ir join da.ISPIT i on ir.SKGODINA = i.SKGODINA and ir.OZNAKAROKA = i.OZNAKAROKA
                      join da.DOSIJE d on d.INDEKS = i.INDEKS
                      join da.PREDMET p on p.ID = i.IDPREDMETA
--Izdvojiti podatke o ispitima za koje važi da je broj dobijenih
--bodova na ispitu 6 puta veći od broja bodova koje nosi predmet
--koji je polagan na ispitu.
where status = 'o' and i.POENI > 6*p.ESPB