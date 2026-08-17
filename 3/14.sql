--Izdvojiti podatke o predmetima koje su polagali svi studenti iz Berana koji studiraju smer sa oznakom I.
--ne postoji student iz Berana sa I smera tako da nije polagao predmete(unutrasnji upit)

select *
from da.PREDMET as p
where not exists(
    select *
    from da.dosije d join da.STUDIJSKIPROGRAM sp on d.IDPROGRAMA = sp.ID
                                                        and sp.OZNAKA='i'
                                                        and MESTORODJENJA = 'Berane'
    where not exists(
        select *
        from da.ISPIT as i
        where i.INDEKS=d.INDEKS
        and i.IDPREDMETA = p.ID
        and STATUS='o'
    )
);
