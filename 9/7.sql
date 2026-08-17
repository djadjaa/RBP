--Napraviti tabelu broj_predmeta koja ima jednu kolonu broj tipa smallint
create table broj_predmeta (
    broj smallint
);

-- i u nju uneti jedan entitet koji predstavlja broj predmeta u tabeli predmet
insert into broj_predmeta
select count(*)
from da.predmet;

--ispis
select *
from broj_predmeta;

--Napraviti okidač koji ažurira tabelu broj_predmeta tako
--što povećava vrednosti u koloni broj za 1 kada se unese novi predmet u tabelu predmet.
create trigger uneti_predmet
    after insert on da.PREDMET
    for each row
    begin atomic
        update broj_predmeta
        set broj = broj+1;
    end;
--Napisati okidač koji ažurira tabelu broj_predmeta
--tako što smanjuje vrednost u koloni broj za 1 kada se obriše predmet iz tabele predmet.
create trigger obrisi_predmet
    after delete on da.PREDMET
    for each row
    begin atomic
        update broj_predmeta
        set broj = broj - 1;
    end;
--Uneti podatke o novom predmetu
--čiji je id 2002, oznaka predm1, naziv Predmet 1, i ima 15 espb.
insert into da.predmet (id,oznaka,naziv,ESPB)
values(2002,'predm1', 'Predmet 1', 15);

--ispis
select *
from broj_predmeta;

--pokusacemo da obrisemo:
delete from da.predmet
where id=2002;

--ispis
select *
from broj_predmeta;

--brisanje triggera i tabele
DROP TABLE BROJ_PREDMETA;
DROP TRIGGER uneti_predmet;
DROP TRIGGER OBRISI_PREDMET;