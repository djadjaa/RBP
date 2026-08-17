/*
Za svakog studenta koji je položio između 15 i 25 bodova i čije ime sadrži malo ili veliko slovo o ili a
izdvojiti indeks, ime, prezime, broj prijavljenih ispita,
broj različitih predmeta koje je prijavio,
broj ispita koje je položio i prosečnu ocenu.
Rezultat urediti prema indeksu.
*/

select d.indeks, ime, prezime,
       count(*) brprijavljenih,
       count(distinct i.IDPREDMETA) brrazlicitihprijavljenihpredmeta,
       sum(case
            when status='o' and ocena>5 then 1
            else 0
           end) brpolozenihispita,
       dec(round(avg(case
            when ocena>5 and status='o' then ocena*1.0
            else null
          end),2),4,2) prosek
from da.DOSIJE d join da.ispit i on i.INDEKS = d.INDEKS
    join da.PREDMET p on p.id = i.IDPREDMETA
where lower(ime) like '%o' or lower(prezime) like '%a'
group by d.indeks, ime, prezime
--sumiranje polozenih espbova
--Za svakog studenta koji je položio između 15 i 25 bodova
having sum(case
            when ocena>5 and status='o' then espb
            else 0
           end) between 15 and 25
order by d.INDEKS;