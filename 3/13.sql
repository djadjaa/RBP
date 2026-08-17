/*
Za studente koji su polagali ispit u ispitnom roku održanom u 2018/2019. šk. godini izdvojiti podatke o položenim ispitima.
Izdvojiti indeks, ime, prezime studenta, naziv položenog predmeta, oznaku ispitnog roka i školsku godinu u kojoj je ispit položen.
*/

select i.INDEKS, st.IME, st.PREZIME, p.NAZIV, i.OZNAKAROKA, i.SKGODINA
--spajanje
from da.DOSIJE st join DA.ISPIT i on st.INDEKS = i.INDEKS and ocena > 5 and status = 'o'
                  join da.PREDMET p on i.IDPREDMETA = p.ID
--gde izvuceni podaci moraju ispuniti ovaj podupit
where exists(select *
             from da.ispit i1
             where i1.INDEKS = st.INDEKS
             and i.SKGODINA=2018
             and status='o')