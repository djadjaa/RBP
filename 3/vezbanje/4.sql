--Izdvojiti podatke o prvom održanom ispitnom roku na fakultetu

select *
from da.ISPITNIROK ir
where ir.DATPOCETKA in (select min(DATPOCETKA) from da.ISPITNIROK)