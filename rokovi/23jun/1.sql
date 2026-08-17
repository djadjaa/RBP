select (d.ime || ' ' || d.prezime) "Ime i prezime",
(case when d.POL = 'z' then 'Student' else 'Studentkinja' end) "Student/kinja",
sp.NAZIV,
case when position(' ',sp.naziv)>0
    then substr(sp.naziv,1,position(' ',sp.naziv))
    else sp.naziv
    end
as "Nivo studija"
from da.DOSIJE d
join da.STUDIJSKIPROGRAM sp on sp.ID = d.IDPROGRAMA
--student je najduze na smeru ako ne postoji drugi student sa istog smera koji se upisao ranije
where not exists (
    select *
    from da.dosije d1
    where d1.DATUPISA < d.DATUPISA
    and d1.IDPROGRAMA  = d.IDPROGRAMA
);