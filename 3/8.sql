--Izdvojiti indekse studenata koji su polagali u svim ispitnim rokovima održanim u 2018/2019. šk. godini.

select INDEKS
from da.DOSIJE as d
where not exists (select *
                  from da.ISPITNIROK ir
                  where ir.SKGODINA=2018 and not exists(
                      select *
                      from da.ISPIT as i
                      where i.INDEKS = d.INDEKS
                      and i.SKGODINA = ir.SKGODINA
                      and i.OZNAKAROKA = ir.OZNAKAROKA
                      and i.status = 'o'
                  )
                );