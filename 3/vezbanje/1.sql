--Izdvojiti ime i prezime studenta koji ima priznat ispit.

--ne postoji student kome nije priznat ispit

select st.ime, st.prezime
from da.dosije st
where not exists(
    select *
    from da.PRIZNATISPIT pi
    where pi.INDEKS = st.INDEKS
)