select distinct d.indeks, (d.ime || ' ' || d.prezime) "ime i prezime",
       'Polozeno ' || count(i.IDPREDMETA) || ' predmeta od 6 espb' "komentar"
from da.dosije d
join da.ISPIT i on d.INDEKS = i.INDEKS
                and i.OCENA > 5
                and i.STATUS ='o'
join da.PREDMET p on p.ID = i.IDPREDMETA
where p.ESPB = 6
and not exists (
    select *
    from da.ispit i1
    join da.PREDMET p1 on p1.ID = i1.IDPREDMETA
    where i1.ocena > 5
    and i1.status = 'o'
    and i1.indeks = d.indeks
    and p1.ESPB > 20
)
group by d.indeks, d.ime, d.prezime

union

select distinct d2.indeks, (d2.ime || ' ' || d2.prezime) "ime i prezime",
       'Polozen najtezi predmet' "komentar"
from da.dosije d2
join da.ISPIT i2 on d2.INDEKS = i2.INDEKS
                and i2.OCENA > 5
                and i2.STATUS ='o'
join da.PREDMET p2 on p2.ID = i2.IDPREDMETA
where p2.ESPB = (select max(p3.espb)
                from da.predmet p3);