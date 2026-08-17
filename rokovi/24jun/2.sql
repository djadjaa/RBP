with tmp as (
    select i.INDEKS, i.SKGODINA
    from da.ispit i
    join da.PREDMET p on p.ID = i.IDPREDMETA
    where i.STATUS='o'
    and i.OCENA>5
    --agregatne funkcije moramo pod having kako su  nam one uslov
    --grupisacemo pod odredjenim stavkama
    group by i.INDEKS, i.SKGODINA
    having sum(p.espb) > 30 and count(*) > 5
)
select (d.ime || ' ' || d.prezime) student, i.POENI as poeni, p.NAZIV predmet,
       i.SKGODINA godina,
       (case
           when poeni<=50 then 'Student je pao'
           when poeni in (60,70,80,90) then 'Student zeli visu ocenu'
           else 'Student ne zeli nista da ponisti'
       end
           ) komentar
from da.dosije d
join da.ispit i on d.INDEKS = i.indeks
join da.PREDMET p on p.ID = i.IDPREDMETA
join tmp t on t.SKGODINA = i.SKGODINA
            and t.INDEKS = d.INDEKS
--odvajamo i one studente koji nisu polagali ispit koji ispunjava uslov,
--stoga u resenju ce biti oni predmeti za koje su poeni=null
order by t.INDEKS asc, t.SKGODINA desc;