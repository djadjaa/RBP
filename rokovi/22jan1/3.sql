--a
create table diplomirani (
    indeks integer not null primary key,
    polozeno_espb smallint,
    prosek double,
    datum_prvog_polozenog_ispita date
);

--b

create trigger diplomirani_trigger
    -- након ажурирања датума дипломирања
    after update of datdiplomiranja on da.dosije
    referencing new as n
                old as o
    for each row
    --Унос се врши само ако jе студент пре ажурирања имао непознат датум дипломирања,
    -- а након ажурирања му jе познат датум дипломирања
    when(o.DATDIPLOMIRANJA is null and n.DATDIPLOMIRANJA is not null)
    begin
        insert into diplomirani
        select d.indeks, sum(espb), avg(ocena*1.0), min(d.DATDIPLOMIRANJA)
        from da.dosije d
        join da.ispit i on d.INDEKS = i.INDEKS and ocena > 5 and status = 'o'
        join da.predmet p on p.ID = i.IDPREDMETA
        where d.INDEKS = n.INDEKS
        group by d.indeks;
    end;

--ispisuje one koji nisu diplomirali
select *
from da.DOSIJE
where DATDIPLOMIRANJA is null;

--azuriramo datum diplomiranja za ovog studenta
update da.DOSIJE
set DATDIPLOMIRANJA = current_date
where indeks = 20150109;

--ispis sa tabele diplomirani
select *
from diplomirani;

--pokusavamo da uklonimo datum
update da.DOSIJE
set DATDIPLOMIRANJA=NULL
where indeks = 20150109;

--c

--kopija tabele dosije ( da ne bismo radili sa originalom )
CREATE TABLE DOSIJE1 AS (
SELECT *
FROM DA.DOSIJE)
WITH DATA;

--azuriramo datum diplomiranja onih koji su upisali faks 2015e
update dosije1
set DATDIPLOMIRANJA = current_date
where INDEKS in (
    select d.indeks
    from da.DOSIJE d
    where year(DATUPISA) = 2015
      --postoji barem jedan priznat ispit
    and exists (select *
                from da.PRIZNATISPIT pi
                where pi.INDEKS = d.INDEKS)
    );

select *
from diplomirani;

--vracanje podataka nazad
merge into da.dosije d
using (
    select *
    from dosije1
) as d1
    on d1.INDEKS = d.INDEKS
when matched then
     update
     set datdiplomiranja = d1.DATDIPLOMIRANJA;

--d
--brisemo one koji su mirovali barem jednom
delete from diplomirani
where indeks in (
    select indeks
    from da.STUDENTSKISTATUS ss
    join da.UPISGODINE ug on ss.ID = ug.IDSTATUSA
    where lower(ss.NAZIV) like 'mirovanje%'
    );

--e
drop table diplomirani;
