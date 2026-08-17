select (d.ime || ' ' || d.prezime), p.NAZIV,
       case when DATDIPLOMIRANJA is not null then monthname(d.DATDIPLOMIRANJA) else 'Nije diplomirao' end
from da.dosije d
join da.ispit i on d.INDEKS = i.INDEKS
join da.PREDMET p on p.id = i.idpredmeta
--u poslednjih 6 meseci polozili najmanje 3 predmeta
where 3 <= (
    select count(*) --brojimo predmete
    from da.ISPIT i1
    where i1.OCENA >= 9
    and i1.status = 'o'
    and date(i1.datpolaganja)+6 year >= current_date
    )
--odvajamo podatke o predmetima koji su upisani ali nisu polozeni
and not exists (
    select *
    from da.ispit i2
    where i2.STATUS = 'o' and i2.ocena > 5
)
order by p.naziv desc