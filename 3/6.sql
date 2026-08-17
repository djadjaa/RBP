--ne postoji sk godina koju student nije upisao

select *
from da.dosije as d
where not exists (select *
                  from da.skolskagodina sg
                  where not exists (select *
                                    from da.upisgodine ug
                                    where d.indeks = ug.indeks and sg.skgodina = ug.skgodina
                  )
);