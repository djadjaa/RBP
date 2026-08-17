select d.indeks, d.ime, d.prezime, coalesce((substring(p.NAZIV,1,2) || substring(p.NAZIV,length(p.NAZIV)-1)),'Nema') as Kod
from da.DOSIJE d
    join da.STUDENTSKISTATUS ss on d.IDSTATUSA = ss.ID
    left join da.ISPIT i on i.INDEKS = d.INDEKS
                                and STATUS='o'
                                and ocena>5
                                and DATPOLAGANJA > CURRENT_DATE - 2 YEARS - 6 MONTHS
    join da.PREDMET p on p.ID = i.IDPREDMETA
--aktivan student
where ss.STUDIRA = 1
-- ispit nije ponisten
and not exists(
    select *
    from da.ISPIT i1
    where i1.STATUS = 'x'
    and i1.INDEKS = d.INDEKS --za trenutnog studenta
)