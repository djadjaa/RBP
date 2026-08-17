--Studentima koji su položili neki ispit, izdvojti pored imena i prezimena, naziv predmeta koji su položili iz prvog pokušaja.
    --radimo zadatak gde su polgali ispit iskljucivo jednom
/*
select ime,prezime,naziv
from da.DOSIJE d join DA.ISPIT I on d.INDEKS = I.INDEKS
                join da.PREDMET p on i.IDPREDMETA = p.id
where status = 'o' and not exists(select *
                                  from da.ISPIT i2
                                  where i2.INDEKS = d.INDEKS and i2.IDPREDMETA = i.IDPREDMETA
                                  and not(i.OZNAKAROKA=i2.OZNAKAROKA and i.SKGODINA = i2.SKGODINA)) --moze and (i.OZNAKAROKA<>i2.OZNAKAROKA or i.SKGODINA <> i2.SKGODINA)
                                  and status not in ('p','n')

*/

--br polaganja = 1

with pomocna as (
    select i.indeks, p.naziv, count(*) polagano,
           sum(case when ocena>5 and status='o' then 1 else 0 end) polozeno
    from da.ispit i join da.predmet p on i.IDPREDMETA=p.id
    group by i.indeks, p.naziv, p.ID
)
select ime,prezime,d.INDEKS,NAZIV
from da.DOSIJE d join pomocna tmp on d.INDEKS = tmp.INDEKS
where polagano=1 and polozeno=1

/*
SA CASA KOD - NE RADI
with pomocna as(select INDEKS,IDPREDMETA,count(*) polagano, count (case when ocena>'5' and status='o' then 1 else null end) polozeno
                from da.ISPIT
                where status not in ('p', 'n')
                group by INDEKS, IDPREDMETA )
select ime,prezime,DOSIJE.INDEKS,NAZIV
from pomocna join da.DOSIJE on pomocna.INDEKS = dosije.INDEKS
            join da.PREDMET on pomocna.IDPREDMETA = PREDMET.ID
where polozeno = polagano*/

