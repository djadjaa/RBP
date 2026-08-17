/* full join jer spajamo i one koji nemaju svoj par*/
select IME,PREZIME,INDEKS,DATDIPLOMIRANJA,NAZIV
from da.DOSIJE d full outer join da.ISPITNIROK ir
    on d.DATDIPLOMIRANJA = ir.DATKRAJA
