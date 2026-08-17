CREATE TABLE ISPIT1 AS (
SELECT *
FROM DA.ISPIT
) WITH DATA;

create view ispiti_m as
    select i.*
    from ispit1 i
    --trazimo studenta koji se zove marko ili marija
    where indeks in (
        select indeks
        from da.dosije
        where ime in('Marko','Marija')
        )
      --i da li je taj student polozio u jan1 2018e
    and exists (
        select *
        from ispit1 i1
        where i.indeks = i1.indeks
        and SKGODINA = 2018
        and oznakaroka = 'jan1'
        and ocena>5
        and status = 'o'
    ) with check option;

--upiti
insert into ispiti_m(indeks,idpredmeta,SKGODINA,OZNAKAROKA,status,poeni,ocena)
values(20150013,2027,2018,'sep2', 'o', 40, 5);

--VALUES(20150001, 2027, 2018, 'sep2', 'o', 40, 5);
--VALUES(20150001, 2027, 2018, 'sep2', 'o', 40, 5);

update ispiti_m
set DATPOLAGANJA = current_date
where indeks = 20150013 --WHERE INDEKS=20150001
and IDPREDMETA=2017
and skgodina = 2018
and OZNAKAROKA='sep2';

delete from ispiti_m
where indeks = 20150013 --WHERE INDEKS=20150001
and IDPREDMETA=2027
and skgodina = 2018
and OZNAKAROKA='sep2';


