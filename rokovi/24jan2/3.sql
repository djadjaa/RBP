create table smerovi (
    id integer primary key,
    naziv varchar(100),
    nivo varchar(10),
    studenti integer,
    prosek double,

    constraint nivo_ogranicenja check (nivo in ('osnovne','master', 'doktorske'))
);

create function to_cm(len integer, mera char(1))
returns integer
return
    (case when lower(mera)='d' then len*10
        when lower(mera)='m' then len*100
        when lower(mera)='k' then len*1000
        else -1
        end);

insert into smerovi(id,naziv,nivo,studenti)
select sp.ID, sp.NAZIV, 'osnovne' , count(distinct d.INDEKS)
from da.dosije d
join da.STUDIJSKIPROGRAM sp on sp.ID = d.IDPROGRAMA
where sp.IDNIVOA=1
group by sp.ID, sp.NAZIV;

merge into smerovi as s
using (
    select sp.ID, sp.naziv,
           (case when sp.IDNIVOA = 1 then 'osnovne'
                when sp.IDNIVOA = 2 then 'master'
                when sp.IDNIVOA = 3 then 'doktorske'
            end) as nivo,
        count(distinct d.INDEKS) broj, avg(i.OCENA*1.0) prosek
    from da.dosije d
    join da.STUDIJSKIPROGRAM sp on sp.ID = d.IDPROGRAMA
    left join da.ispit i on i.INDEKS = d.INDEKS
                        and i.ocena>5
                        and i.status ='o'
    group by sp.id,sp.NAZIV,sp.IDNIVOA
    ) as n
on(n.ID = s.id) --primarni kljuc
when matched then
    update
    set s.prosek = n.prosek
when not matched then
    insert values(n.id,n.naziv,n.nivo,n.broj,n.prosek);

delete from smerovi s
where s.studenti < 100 and s.prosek>9.0