select ir1.NAZIV, ir2.NAZIV
from da.ISPIT i1 join da.ISPIT i2 on
    i1.INDEKS = i2.INDEKS and i1.IDPREDMETA = i2.IDPREDMETA
    and i1.STATUS not in ('p','n') and i2.STATUS not in ('p','n')
    join da.ISPITNIROK ir1 on i1.SKGODINA = ir1.SKGODINA
                                  and i1.OZNAKAROKA = ir1.OZNAKAROKA
    join da.ISPITNIROK ir2 on i2.SKGODINA = ir2.SKGODINA
                                and i2.OZNAKAROKA = ir2.OZNAKAROKA
where ir1.NAZIV < ir2.NAZIV /*leksikografski poredak*/
