select d.indeks, d.ime, d.prezime, d.MESTORODJENJA, decimal(avg(i.ocena*1.0),5,2) prosek,
       d.ime || ' ' || d.prezime || ' (' ||
       (case when d.MESTORODJENJA like '%Beograd%' then 'Bg' else d.MESTORODJENJA end)
           || ')' Kod
from da.DOSIJE d
join da.ispit i on i.INDEKS = d.INDEKS
group by d.indeks, d.ime, d.prezime, d.MESTORODJENJA
