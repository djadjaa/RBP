select d1.indeks indeks1, (d1.ime || ',' || d1.prezime) student1,substr(d1.mestorodjenja,1, 4) || substr(d1.ime,1,1) || substr(d1.prezime,1,1) as sifra1,
       d2.indeks indeks2, (d2.ime || ',' || d2.prezime) student1,substr(d2.mestorodjenja,1, 4) || substr(d2.ime,1,1) || substr(d2.prezime,1,1) as sifra2
from da.DOSIJE d1
join da.dosije d2
    on d1.DATUPISA = d2.DATUPISA
    and substr(d2.mestorodjenja,1, 4) = substr(d1.mestorodjenja,1, 4)
    and d1.INDEKS <> d2.INDEKS
join da.ISPIT i1 on d1.INDEKS = i1.INDEKS
join da.ISPIT i2
    on d2.INDEKS = i2.INDEKS
    and i1.IDPREDMETA = i2.IDPREDMETA
where i1.STATUS = 'o'
    and i2.STATUS = 'o'
    and i1.OCENA = i2.ocena + 5;

