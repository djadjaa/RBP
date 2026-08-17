with tmp as (
    select count(*) brupisa,  p.naziv, d.indeks, sp.id, i.status, i.ocena
    from da.UPISANKURS uk
    join da.DOSIJE d on uk.INDEKS = d.INDEKS
    join da.STUDIJSKIPROGRAM sp on d.IDPROGRAMA=sp.ID
    join da.ispit i on uk.INDEKS = i.INDEKS
                           and uk.SKGODINA = i.SKGODINA
                           and uk.IDPREDMETA = i.IDPREDMETA
    join da.PREDMET p on uk.IDPREDMETA = p.ID
    group by d.indeks, p.naziv, sp.id, i.status, i.ocena
)

select distinct d.indeks, (d.ime || ' ' || d.prezime) "ime i prezime",
       (case when ss.NAZIV = 'Budzet' and up.brupisa > 4
            then sp.NAZIV
            when up.brupisa = 5
            then up.naziv || ' ' ||
                 coalesce((case when up.STATUS = 'o' and up.ocena > 5 then up.ocena
                end),5)
            end) as "Komentar",
    (case when ss.NAZIV = 'Budzet' and up.brupisa > 4 then dayname(d.datupisa)
        when up.brupisa = 5 then
            (case when up.status = 'o' and up.ocena > 5 then dayname(i.datpolaganja)
            else null end)
        end) "Naziv dana"
from tmp up
join da.dosije d on up.indeks = d.indeks
join da.ispit i on i.INDEKS = d.INDEKS
join da.STUDENTSKISTATUS ss on ss.ID=d.IDSTATUSA
join da.STUDIJSKIPROGRAM sp on sp.ID = d.IDPROGRAMA
where (ss.NAZIV = 'Budzet' and up.brupisa > 4) or up.brupisa = 5
order by d.INDEKS asc, "Naziv dana" desc