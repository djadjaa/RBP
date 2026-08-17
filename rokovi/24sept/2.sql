with diplomci as (
    select count(*) num, d.MESTORODJENJA
    from da.DOSIJE d
    where d.DATDIPLOMIRANJA is not null
    group by d.MESTORODJENJA
),
ukupno as (
    select d.MESTORODJENJA, count(*) uk
    from da.dosije d
    group by d.MESTORODJENJA
),
nediplomci as (
    select avg(i.OCENA*1.0) prosek, d.MESTORODJENJA
    from da.DOSIJE d
    join da.ispit i on d.INDEKS = i.INDEKS
    where DATDIPLOMIRANJA is null
    and i.STATUS = 'o'
    and i.OCENA > 5
    group by d.MESTORODJENJA
    having count(*) >=10
)
select u.mestorodjenja mesto,
       (case when
           (dip.num*1.0/u.uk) > 0.3333
            then decimal((dip.num*100.0/u.uk),5,2) ||
                 '% studenata je diplomiralo'
            when nedip.prosek > 8.0
            then 'prosek mesta je ' || decimal(nedip.prosek,5,2)
        end) komentar
from ukupno u
left join diplomci dip on u.MESTORODJENJA = dip.MESTORODJENJA
left join nediplomci nedip on u.MESTORODJENJA = nedip.MESTORODJENJA
where (dip.num*1.0/u.uk) > 0.3333 or nedip.prosek > 8.0
order by mesto asc;
