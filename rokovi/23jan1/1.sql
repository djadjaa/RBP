select
    (case
        when pol = 'm' then 'student'
        when pol = 'z' then 'studentkinja'
    end
    || ' ' || '<' || prezime || '> <' || ime || '>')
    as student, d.indeks, d.DATUPISA, d.MESTORODJENJA, sp.NAZIV,
    coalesce(case when (i.ocena > 5 and i.status = 'o') then p.NAZIV end, 'Nema polozenih predmeta')
    as "naziv predmeta", i.ocena
from da.dosije d
join da.ispit i on i.INDEKS = d.INDEKS
join da.PREDMET p on p.ID = i.IDPREDMETA
join da.STUDIJSKIPROGRAM sp on sp.id = d.IDPROGRAMA
where d.MESTORODJENJA like '%Beograd%'
and DATUPISA = (
    select min(d1.DATUPISA)
    from da.dosije d1
    where d1.IDPROGRAMA = d.IDPROGRAMA
    )