select *
from da.DOSIJE d, da.ISPIT i /*preimenovanje*/
where i.INDEKS = d.INDEKS /*poredjenje id-eva*/

