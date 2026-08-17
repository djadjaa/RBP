--Izdvojiti indekse studenata koji su položili bar jedan predmet koji nije položio student sa indeksom 22/2017

select indeks
from da.ispit i1
--izdvajamo predmet koji su svi polozili osim studenta sa indeksom 22/2017
where idpredmeta not in (select idpredmeta
                        from da.ispit i2
                        where i2.indeks = 20170022
                        and i2.status = 'o'
                        )
and i1.ocena > 5 and i1.status = 'o'