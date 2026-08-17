CREATE TABLE ISPIT1 AS (
SELECT *
FROM DA.ISPIT
) WITH DATA;

create view ispiti_mp as
    select i.*
    from da.dosije d
    join ispit1 i on d.indeks = i.indeks
    where d.ime = 'Marko' and d.PREZIME = 'Petrovic';

update ispiti_mp
set DATPOLAGANJA=null;

--II nacin
create view ispiti_mp1 as
    select *
    from ISPIT1 i
    where exists (
        select *
        from da.dosije d
        where i.indeks = d.indeks
        and d.ime ='Marko' and d.PREZIME='Petrovic'
    );

update ispiti_mp1
set DATPOLAGANJA=null;