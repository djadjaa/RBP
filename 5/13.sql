
--Izdvojiti naziv predmeta i ime i prezime studenta. Ime i prezime studenta izdvojiti u jednoj koloni.
select p.NAZIV, coalesce(ime || ' ' || prezime,'nema') --Za predmete sa najmanjim brojem espb koje nije položio nijedan student umesto imena i prezimena ispisati nema.
----Za svaki predmet koji nosi najmanje espb bodova izdvojiti studente koji su ga položili.
from da.PREDMET p left join da.ispit i on p.id = i.IDPREDMETA and status='o' and ocena > 5--radimo left join jer proveravamo studente koji nisu polozili predmet
                  left join da.DOSIJE d on d.INDEKS = i.INDEKS --i ovde da ne bismo izgubili ceo red
where espb = (select min(espb)
              from da.PREDMET) --and status='o' and ocena > 5
 --nije neophodan kvantifikator jer vracamo 1 vr
and ime is null

--ako imamo u zadatku AKO NEMAMO/IMAMO radimo left/right join !!!!