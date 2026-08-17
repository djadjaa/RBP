create view studenti_sa_10 as
    --Izdvojiti samo kolone iz tabele dosije koje su neophodne da bi mogao da se izvrši unos podataka o novom studentu preko pogleda
    select indeks, idprograma, ime,prezime,idstatusa,datupisa
    from da.dosije d
    where exists(
        select distinct indeks
        from da.ispit i
        where i.indeks = d.indeks
        and status = 'o' and ocena = 10
    ) with check option;

--insert into studenti_sa_10 (indeks, idprograma, ime, prezime, idstatusa, datupisa)
--value (20200015,1025,'Marko','Markovic')

select indeks, idprograma, ime,prezime,idstatusa,datupisa
from studenti_sa_10