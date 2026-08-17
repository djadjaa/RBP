create table stats (
    mesto varchar(30) not null primary key,
    broj_studenata integer,
    broj_diplomiranih integer,
    udeo_studenata double default 0
);

create function izracunaj_udeo (str varchar(30))
returns decimal
return
    (select decimal((sum(case when d.MESTORODJENJA LIKE '%' || str || '%' then 1.0 else 0 end)*100.0/count(distinct d.indeks)*1.0),5,2)
    from da.dosije d);

create trigger st_trigger
    before insert
    on stats
    referencing new as n
    for each row
    begin
        set n.udeo_studenata = izracunaj_udeo(n.mesto);
    end;

insert into stats(mesto, broj_studenata, broj_diplomiranih)
select d.MESTORODJENJA, count(distinct d.INDEKS),
       sum(case when d.DATDIPLOMIRANJA is not null then 1 else 0 end)
from da.DOSIJE d
where d.MESTORODJENJA like 'B%' --WHERE SUBSTR(MESTORODJENJA,1,1) = 'B'
group by d.MESTORODJENJA;

drop function izracunaj_udeo;
drop trigger st_trigger;
drop table stats;
