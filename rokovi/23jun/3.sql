create table stats (
    indeks integer primary key,
    sest integer 0 default,
    sedam integer 0 default,
    osam integer 0 default,
    devet integer 0 default,
    deset integer 0 default,
    polozeno_predmeta integer
);

drop table stats;

create function izracunaj_prosek(sest integer,sedam integer, osam integer, devet integer, deset integer)
returns double
return values((sest*6.0+sedam*7.0+osam*8.0+devet*9.0+deset*10.0)/(sest+sedam+osam+devet+deset+0.0));

insert into stats(indeks,sedam,osam)
select d.indeks, sum(case when i.ocena=7 then 1 else 0 end),
       sum(case when i.ocena=8 then 1 else 0 end)
from da.DOSIJE d
join da.ISPIT i on d.INDEKS = i.INDEKS
                and i.OCENA>5
                and i.STATUS = 'o'
where not exists (select *
                  from da.ispit i1
                  where i1.INDEKS = i.indeks
                  and i1.STATUS ='o'
                  and i1.OCENA=6)
group by d.indeks;

create trigger stats_trigger
    before insert on stats
    referencing new as n
    for each row
    begin atomic
        set (n.sest, n.sedam, n.osam, n.devet, n.deset, n.polozeno_predmeta) =
            (select sum(case when i.ocena=6 then 1 else 0 end),
                    sum(case when i.ocena=7 then 1 else 0 end),
                    sum(case when i.ocena=8 then 1 else 0 end),
                    sum(case when i.ocena=9 then 1 else 0 end),
                    sum(case when i.ocena=10 then 1 else 0 end),
                    count(*)
             from da.ispit i
             where i.OCENA > 5 and i.STATUS='o'
             and i.INDEKS = n.indeks
            );
    end;

drop function izracunaj_prosek;

drop trigger stats_trigger;