/*
Za sve studente koji su fakultet upisali u julu ili septembru kod kojih su ime i prezime iste dužine,
izdvojiti informacije o polaganjima svih predmeta čiji naziv počinje slovom P.
Izdvojiti indeks studenta, ime i prezime studenta u obliku prezime razmak ime (kolonu nazvati Prezime pa ime),
naziv predmeta i dobijenu ocenu. U rezultatu izdvojiti i podatke o studentima koji su fakultet upisali u julu ili septembru,
a nisu polagali predmet čiji naziv pocinje slovom P. U ovom slučaju umesto predmeta ispisati ----, a umesto ocene -1.
*/

/*
select d.indeks, d.indeks, d.prezime || ' ' || d.ime as "Prezime i ime", p.NAZIV, i.OCENA
from da.DOSIJE d join da.ISPIT i on d.indeks = i.indeks
    join da.PREDMET p on p.id = i.IDPREDMETA and OCENA>5 and status='o' and p.NAZIV like 'P%'
where month(DATUPISA) = 7 or month(DATUPISA) = 9;
*/

--Izdvojiti indeks studenta, ime i prezime studenta u obliku prezime razmak ime
--(kolonu nazvati Prezime pa ime), naziv predmeta i dobijenu ocenu.
select d.indeks, concat(concat(d.PREZIME,' '),d.ime) as "Prezime i ime", p.NAZIV, i.OCENA
from da.DOSIJE d join da.ISPIT i on d.indeks = i.indeks
    join da.PREDMET p on p.id = i.IDPREDMETA
--Za sve studente koji su fakultet upisali u julu ili septembru
where month(DATUPISA) = 7 or month(DATUPISA) = 9
--kod kojih su ime i prezime iste dužine
and length(d.ime) = length(d.prezime)
--izdvojiti informacije o polaganjima svih predmeta čiji naziv počinje slovom P.
and p.NAZIV like 'P%'
and i.status not in ('p','n')

--U rezultatu izdvojiti i podatke o studentima koji su fakultet upisali u julu ili septembru,
--a nisu polagali predmet čiji naziv pocinje slovom P. U ovom slučaju umesto predmeta ispisati ----, a umesto ocene -1.
union

select d.indeks, concat(concat(d.PREZIME,' '),d.ime) as "Prezime i ime", '----', '-1'
from da.DOSIJE d
--Za sve studente koji su fakultet upisali u julu ili septembru
where month(DATUPISA) = 7 or month(DATUPISA) = 9
--a nisu polagali predmet koji pocinje na P:
and not exists(
    select i.indeks
    from da.ispit i join da.predmet p on i.IDPREDMETA = p.ID
    where i.INDEKS=d.INDEKS and p.NAZIV like 'P%' and i.status not in ('p','n')
    )

--OCENA>5 and status='o' ne dodajemo ovo jer polagati != poloziti

--mozemo i d.prezime || ' ' || d.ime umesto concat
