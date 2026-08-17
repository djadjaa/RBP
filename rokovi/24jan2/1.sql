select p1.NAZIV,p2.NAZIV
from da.PREDMET p1
join da.predmet p2 on p1.id = p2.ID
where p1.ESPB = p2.ESPB
and p1.NAZIV like '___ri%'
and length(p2.naziv) > 4
and exists(
        select *
        from da.dosije d
        join da.ISPIT i1 on i1.INDEKS = d.INDEKS
        join da.ispit i2 on i2.INDEKS = d.indeks
                        and i1.SKGODINA = i2.SKGODINA
                        and i2.STATUS='o' and i1.STATUS='o'
                        and i2.OCENA > 5 and i1.OCENA>5
        where p1.ID = i1.IDPREDMETA
        and p2.id = i2.IDPREDMETA
    );