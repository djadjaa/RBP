select ir.NAZIV, ocena
from da.ISPITNIROK ir left join da.ISPIT i
                    on  ir.OZNAKAROKA = i.OZNAKAROKA and ir.SKGODINA = i.SKGODINA
                        and OCENA>5 and status = 'o'
/*where - svaki red mora da zadovolji uslov, a join on - isto ali za spajanje tabela*/