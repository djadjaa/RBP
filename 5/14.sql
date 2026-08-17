--izdvojiti indeks, ime, prezime, broj prijavljenih ispita, broj različitih predmeta koje je prijavio, broj ispita koje je položio i prosečnu ocenu.
select i.INDEKS,ime,PREZIME,
       count(*) br_prijavljenih_ispita,
       count(distinct IDPREDMETA) br_razlicitih_predmeta,
       count(case when ocena > 5 and status = 'o' then 1 else 0 end) brpolozenihispita,
       avg(case when ocena > 5 and status = 'o' then 1 else null end) prosecnaocena --ne stavljamo 0 jer bi se smanjila prosecna ocena u tom slucaju
--tabele dosije, ispit, predmet
from da.DOSIJE d join da.ISPIT i on d.INDEKS = i.INDEKS
                join da.PREDMET p on i.IDPREDMETA = p.ID
group by i.indeks,ime,PREZIME
having sum(case when ocena>5 and status='o' then ESPB else 0 end) between 15 and 25 --sumiramo polozene espb poene