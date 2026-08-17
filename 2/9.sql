select distinct d.indeks,ime,prezime
from da.DOSIJE d join da.ISPIT i on d.INDEKS = i.INDEKS
    join da.PREDMET p on p.ID =  i.IDPREDMETA
where PREZIME LIKE '___a%c'and ESPB between 2 and 10
    and STATUS='o' and OCENA in (6,8,10)
    and DATPOLAGANJA BETWEEN '05.01.2018' and '15.12.2018'
order by PREZIME asc, IME desc