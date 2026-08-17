--Pronaći nazive ispitnih rokova u kojima su polagali svi studenti koji imaju bar jednu ocenu 10
--racunamo razliku skupova gde su studenti koji su polagali i studenti koji su dobili barem jednu desetku

/*
tumacenje je sledece: "ne postoji ispitni rok u kom je polagao student sa bar jednom desetkom a da nije polozio ispit"
svaki ispit koji je taj student polagao u tom roku je polozio i bar jedna od njegovih ocena je 10
*/

select ir.naziv
from da.ISPITNIROK ir
where not exists(
    select *
    from da.dosije d
    where exists(
        select i.indeks
        from da.ispit i
        where i.OCENA=10 and i.STATUS='o' and i.INDEKS=d.INDEKS
        and not exists(
            select *
            from da.ispit i
            where i.SKGODINA = ir.SKGODINA
              and i.OZNAKAROKA = ir.OZNAKAROKA
              and i.INDEKS = d.INDEKS
              and i.STATUS not in ('p','n')
        )
    )
);

/*VRV TACNO RESENJE

select distinct d.ime, d.prezime, ir.naziv, i.OCENA
from da.ISPITNIROK ir join da.ISPIT i on ir.SKGODINA = i.SKGODINA
    join da.DOSIJE d on d.INDEKS= i.INDEKS
where ir.naziv in(select indeks
             from da.ispit i

except

select ir.naziv, i.OCENA
from da.ISPITNIROK ir join da.ISPIT i on ir.SKGODINA = i.SKGODINA
    join da.DOSIJE d on d.INDEKS= i.INDEKS
where not exists(select *
                from da.DOSIJE as D1
                where not exists(select *
                                 from da.ISPIT i
                                 where d1.INDEKS = i.INDEKS
                                 and i.SKGODINA=ir.SKGODINA
                                 and i.OZNAKAROKA = ir.OZNAKAROKA
                                 and i.STATUS='o'));*/