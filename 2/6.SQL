select ime,prezime,d.INDEKS,NAZIV,OCENA
from da.DOSIJE d join da.ISPIT i on d.INDEKS = i.INDEKS
    join da.PREDMET p on i.IDPREDMETA = p.ID
where STATUS = 'o' and OCENA > 5