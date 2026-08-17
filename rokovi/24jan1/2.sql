with jedinistud as (
    select d.INDEKS, ug.SKGODINA
    from da.DOSIJE d
    join da.UPISGODINE ug on d.INDEKS = ug.INDEKS
    --ne postoji nijedan student sa istim mestom rodjenja
    where not exists (
            select *
            from da.dosije d1
            join da.UPISGODINE ug1
            on d1.INDEKS = ug1.INDEKS
            where d1.MESTORODJENJA = d.MESTORODJENJA
                and d1.indeks <> d.indeks
                and ug1.SKGODINA = ug.SKGODINA
         )
),
polozenopet as (
    select d.indeks, sum(case when p.VRSTA='obavezan' then 1 else 0 end) brojpolozenih
    from da.dosije d
        --ispit je polozen
    left join da.ispit i on d.INDEKS = i.INDEKS
                    and i.OCENA>5
                    and i.STATUS='o'
    left join da.PREDMETPROGRAMA p on p.IDPREDMETA = i.IDPREDMETA
    group by d.indeks
    having sum(case when p.VRSTA='obavezan' then 1 else 0 end) < 5
)
select (d.ime || ' ' || d.prezime) as "ime i prezime",
       (case when d.POL = 'z' then 'Studentkinja je jedina iz mesta '
        else 'Student je jedini iz mesta ' end  || d.MESTORODJENJA ||
        case when d.pol = 'z' then ' koja je upisala ' else ' koji je upisao ' end
        || js.SKGODINA || ' skolsku godinu') as "komentar",
        current_date  - d.DATUPISA "Proteklo dana"
from da.DOSIJE d
join jedinistud js on d.indeks = js.indeks
join polozenopet pp on pp.INDEKS = d.INDEKS
order by current_date  - d.DATUPISA desc;