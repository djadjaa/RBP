select i.INDEKS,d.IME, d.PREZIME, i.OCENA, p.NAZIV
from da.ISPIT i join da.DOSIJE d
    on i.INDEKS = d.INDEKS
    join da.PREDMET p
        on p.ID = i.IDPREDMETA
    and i.OCENA > '5' and i.STATUS = 'o'
