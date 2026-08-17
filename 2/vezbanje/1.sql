--Izdvojiti podatke o priznatim ispitima sa poznatom ocenom.
select d.ime, d.PREZIME, pi.ocena
from da.PRIZNATISPIT pi join da.DOSIJE d on pi.INDEKS = d.INDEKS