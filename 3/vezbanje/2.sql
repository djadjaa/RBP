--izdvojiti nazive predmeta koje su polagali svi studenti.

--ne postoji predmet koji student nije polagao

select p.NAZIV
from da.PREDMET p
where not exists(
    select *
    from da.DOSIJE st join da.ISPIT i on st.indeks = i.indeks
    where STATUS='o'
)