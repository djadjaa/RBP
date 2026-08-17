--ne postoji ispitni rok u kojem student nije polagao -> izasao je u svakom ispitnom roku i polagao

select indeks
from da.dosije as d
where not exists (select *
                from da.ispitnirok ir
                where not exists (select *
                                from da.ispit as i
                                where i.indeks = d.indeks
                                and i.skgodina = ir.skgodina
                                and i.oznakaroka = ir.oznakaroka
                                and i.status = 'o'  --isto sto i 'I.STATUS NOT IN ('p', 'n')'
                                )
                );