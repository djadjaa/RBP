--Izdvojiti podatke o studentima koji su polagali sve predmete od 30 espb bodova

--ne postoji student koji nije polagao predmet od 30 espb

select st.ime, st.prezime
from da.DOSIJE st
where not exists(select *
                 from da.ISPIT i join da.PREDMET p on i.IDPREDMETA = p.ID
                 where st.INDEKS = i.INDEKS
                 and ESPB<>30)