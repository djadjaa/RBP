select d.INDEKS, ime,prezime, decimal(avg(ocena*1.0),4,2) prosek ,min(ocena) najmanjaocena,max(ocena) najvecaocena
from da.dosije d join da.ispit i on d.INDEKS = i.INDEKS
where year(DATUPISA) = 2018 and ocena>5 and status='o'
group by d.indeks, ime, prezime

/*
select *
from da.dosije d join da.ispit i on d.INDEKS = i.INDEKS
where year(DATUPISA) = 2018 and exists(select *
                                       from da.ISPIT i2
                                       where i2.indeks = d.indeks
                                       and i2.STATUS='o'
                                       and ocena>5) --ovako nalazimo da li je polagao barem jedan ispit
*/