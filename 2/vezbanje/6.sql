/*
Izdvojiti podatke o studentima i njihovim upisanim predmetima od 5, 10, 12 ili 25 espb čiji naziv počinje sa Pr i sadrži malo slovo o.
Izdvojiti podatke samo za školske godine u intervalu od 2016/2017. do 2020/2021.
Izdvojiti indeks, ime, prezime studenta, školsku godinu, naziv upisanog predmeta i broj espb predmeta.
Rezultat urediti prema indeks, školskoj godini i oznaci predmeta.
*/

select st.INDEKS, st.IME, st.PREZIME, uk.SKGODINA, p.NAZIV, p.ESPB, p.OZNAKA
from da.DOSIJE st join da.UPISANKURS uk on  st.INDEKS = uk.INDEKS
                  join da.PREDMET p on p.ID = uk.IDPREDMETA
where p.ESPB in (5,10,12,25) and uk.SKGODINA between 2016 AND 2020 and p.NAZIV like 'Pr%o%'
order by st.INDEKS, uk.SKGODINA, p.OZNAKA