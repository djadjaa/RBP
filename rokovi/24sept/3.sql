create table STATISTIKA_PREDMETA (
    ID integer not null primary key,
    POLOZILO integer,
    PALO integer,
    PONISTILO integer,
    USLOVLJENO integer,
    USLOVLJAVA integer,
    foreign key fk_id (ID) references da.predmet
);

create function INFORMACIJE_ISPITNI_ROK(var_skgodina integer, var_oznakaroka varchar(30), var_ocena smallint)
returns varchar(100)
return
    select (case when count(*)=0 then 'ne moze' else
        'polozeno ' || count(*) || ' ispita sa ocenom ' || var_ocena end)
    from da.ispit i
    where i.OZNAKAROKA = var_oznakaroka
    and i.SKGODINA = var_skgodina
    and i.STATUS = 'o'
    and i.OCENA > 5;

insert into STATISTIKA_PREDMETA (ID,POLOZILO,PALO,PONISTILO)
select p.ID idpr,
       sum(case when i.OCENA>5 and i.status ='o' then 1 else 0 end),
       sum(case when i.ocena=5 and i.status = 'o' then 1 else 0 end),
       sum(case when i.STATUS='x' then 1 else 0 end)
from da.PREDMET p
right join da.ISPIT i on p.id = i.IDPREDMETA
group by p.ID
having count(distinct i.INDEKS)>=500;

create trigger unos_statistike
    after insert on STATISTIKA_PREDMETA
    referencing new as n
    for each row
    begin
        set n.USLOVLJENO = (
            select count(distinct IDUSLOVNOGPREDMETA)
            from da.USLOVNIPREDMET
            where n.id = IDPREDMETA
            ),
        n.USLOVLJAVA = (
            select count(distinct idpredmeta)
            from da.USLOVNIPREDMET
            where IDUSLOVNOGPREDMETA = n.id
            );
    end;

DROP TABLE STATISTIKA_PREDMETA;
DROP FUNCTION INFORMACIJE_ISPITNI_ROK;
DROP TRIGGER UNOS_STATISTIKE;