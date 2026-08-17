/*
Izdvojiti podatke o upisanim školskim godinama studenata.
Izdvojiti indeks, ime i prezime studenta, školsku godinu i datum upisa godine.
Rezultat urediti prema indeksu u opadajućem poretku i školskoj godini u rastućem poretku.
*/

select d.indeks, d.ime, d.prezime, u.skgodina, D.DATUPISA
from da.SKOLSKAGODINA sk join DA.UPISGODINE U on sk.SKGODINA = U.SKGODINA
    join DA.DOSIJE D on D.INDEKS = U.INDEKS
order by d.indeks desc, u.SKGODINA asc