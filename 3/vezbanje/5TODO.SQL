
--izdvojiti njegov naziv i imena i prezimena studenata koji su ga ikada upisali
select naziv, st.ime, st.prezime
from da.DOSIJE st join da.ISPIT i on i.INDEKS = st.INDEKS
                  join da.PREDMET p on i.IDPREDMETA = p.id
----Za predmet koji je prvi polagan na fakultetu
where exists(select *
             from da.ISPIT i1
             where i1.IDPREDMETA = p.id
             and i1.DATPOLAGANJA in (select min(i.DATPOLAGANJA) from da.ISPIT))

/*
select *
from da.ISPITNIROK ir
where ir.DATPOCETKA in (select min(DATPOCETKA) from da.ISPITNIROK)
*/