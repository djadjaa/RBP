--Napraviti tabelu student_polozeno koja za svakog studenta koji je položio barem
-- jedan predmet sadrži podatak koliko je espb bodovoa položio.
-- Tabela ima kolone indeks i espb.

create table student_polozeno (
    indeks integer not null primary key,
    espb smallint
);

--Napraviti tabelu predmet_polozeno koja za svaki predmet koji je položio barem jedan
-- student sadrži podatak koliko je studenata položilo taj predmet.
-- Tabela ima kolone idpredmeta i brojstudenata.

create table predmet_polozeno (
    idpredmeta integer,
    brojstudenata smallint
);

--Uneti podatke u tabelu student_polozeno
-- za studente koji su položili sve obavezne predmete na smeru koji studiraju.
insert into student_polozeno
select d.indeks, sum(espb)
from da.dosije d
join da.ispit i on d.indeks = i.indeks
join da.predmet p on p.id = i.IDPREDMETA
group by d.indeks, d.IDPROGRAMA
--ne postoji student iz grupe koji nije polozio obavezan predmet
having not exists(
    select *
    from da.PREDMETPROGRAMA pp
    where pp.IDPROGRAMA = d.IDPROGRAMA
    and vrsta = 'obavezan'
    and not exists(
        select *
        from da.ispit i1
        where i1.INDEKS = d.INDEKS
        and i1.IDPREDMETA = pp.IDPREDMETA
        and status = 'o' and ocena > 5
    )
);

--Napisati naredbu koja menja tabelu student_polozeno tako što ažurira
-- broj položenih espb bodova za studente o kojima sadrži podatke,
-- a unosi informaicje za studente o kojima ne postoje podaci u tabeli student_polozeno.
merge into student_polozeno sp
using (
    select indeks, sum(espb) polozeno
    from da.ispit i
    join da.predmet p on p.id = i.IDPREDMETA
    where ocena > 5 and status = 'o'
    group by indeks
    ) as tmp
on sp.indeks = tmp.indeks
    --ako imamo info azuriramo br espb
when matched then
    update
    set espb = tmp.polozeno
    --ako nemamo info o studentima onda unosimo ove podatke
when not matched then
    insert
    values(tmp.indeks, tmp.polozeno);

--Uneti podatke u tabelu predmet_polozeno.
insert into predmet_polozeno
select idpredmeta, count(*)
from da.ISPIT
where ocena>5 and status='o'
group by idpredmeta;

--Napraviti okidač koji nakon unosa položenog ispita
--ažurira tabele student_polozeno i predmet_polozeno tako da sadrže podatak o novom ispitu.
create trigger novi_ispit
    after insert on da.ISPIT
    referencing new as new
    for each row
    --nakon unesenog polozenog ispita
    when (new.ocena>5 and new.status='o')
         begin atomic
            --ako vec postoji indeks u nasoj tabeli, onda samo azuriramo br espb za studenta
             if new.indeks in (
                 select indeks
                 from student_polozeno
                 )
                then
                update student_polozeno
                    set espb = espb + (
                        select espb
                        from da.predmet
                        where id = new.IDPREDMETA
                        )
                 where indeks = new.INDEKS;
            --u suprotnom unosimo novog studenta i njegov br espb
             else
                 insert into student_polozeno
                    select new.indeks, espb
                    from da.PREDMET
                    where id=new.IDPREDMETA;
             end if;

            --analogno vazi za predmet, ako ga ima u tabeli, azuriraj broj studenata koji je polozo taj predmet
             if new.idpredmeta in (
                 select idpredmeta
                 from predmet_polozeno
                 )
                 then
                 update predmet_polozeno
                 set brojstudenata = brojstudenata+1;
             --u suprotnom ga unesi u tabelu
             else
                 insert into predmet_polozeno
                 values (new.IDPREDMETA,1);
             end if;
         end;
--unos vrednosti u tabelu

INSERT INTO DA.ISPIT (INDEKS, IDPREDMETA, OZNAKAROKA, SKGODINA, STATUS, POENI, OCENA)
VALUES (20150320, 2010, 'jun2', 2017, 'o', 95, 10);

INSERT INTO DA.ISPIT (INDEKS, IDPREDMETA, OZNAKAROKA, SKGODINA, STATUS, POENI, OCENA)
VALUES (20152003, 1695, 'jun2', 2017, 'o', 95, 10)