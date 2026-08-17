--Ispisati nazive ispitnih rokove takvih da su svi studenti dobili 10 u tom roku.

--upit gde izdvajamo najvece ocene
/*
presporo resenje: (Mozda i tacno)

select distinct ir.NAZIV--, d.ime, d.prezime, i.OCENA
from da.ISPITNIROK ir join da.ispit i on ir.OZNAKAROKA = i.OZNAKAROKA
where i.OCENA >= all (SELECT OCENA
                    FROM DA.ISPIT join da.DOSIJE d on d.INDEKS = i.INDEKS
                    WHERE D.INDEKS = I.INDEKS
                    AND STATUS = 'o')*/


select ir.NAZIV, d.ime, d.prezime, i.OCENA
from da.ISPITNIROK ir join da.ispit i on ir.SKGODINA = i.SKGODINA and ir.OZNAKAROKA = i.OZNAKAROKA
    join da.DOSIJE d on d.INDEKS = i.INDEKS
where i.OCENA >= all (SELECT OCENA
                    FROM DA.ISPIT
                    WHERE D.INDEKS = I.INDEKS
                    AND STATUS = 'o')
