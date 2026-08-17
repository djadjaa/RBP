select substr(i1.INDEKS,5,4) || '/' || substr(i1.INDEKS,1,4)
from da.ISPIT i1
where ocena=10 and STATUS='o' and not exists(
    select *
    from da.ISPIT i2
    where i2.IDPREDMETA = i1.IDPREDMETA and i1.INDEKS<>i2.INDEKS and i2.STATUS='o' --<> razlicito
    and i2.OCENA = 10
)