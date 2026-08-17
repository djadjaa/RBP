--pravi tabelu predmet_student koja čuva podatke koliko studenata
-- je položilo koji predmet.
-- Tabela ima kolone: idpredmeta (tipa integer) i student (tipa smallint).

--kako bismo mogli da pokrenemo komandu create vise puta:
drop table if exists predmet_student;

create table predmet_student (
    idpredmeta integer,
    student smallint
);

--unosi u tabelu predmet_student podatke o obaveznim predmetima
-- na smeru Informatika na osnovnim akademskim studijama (može se uzeti da je id 103).
-- Za svaki predmet uneti podatak da ga je položilo 5 studenata.

insert into predmet_student
--ne moramo samo insert values
--ubacujemo sve id-eve predmeta za studijski program 103 kog je polozilo barem 5 studenata
select idpredmeta, 5
from da.PREDMETPROGRAMA
where IDPROGRAMA = 103 and vrsta = 'obavezan';

--ažurira tabelu predmet_student, tako što predmetima
-- o kojima postoji evidencija ažurira broj studenata koji su ga položili,
-- a za predmete o kojima ne postoji evidencija unosi podatke.
merge into predmet_student ps
--upit je da je ispit polozen
using (
   select idpredmeta, count(*) br
    from da.ispit
    where ocena>5 and status ='o'
    group by idpredmeta
) as p
--uslov poklapanja
--ps je tabela oozgo, p je pomocna tabela upit
on ps.idpredmeta = p.idpredmeta
--ako se poklapaju redovi, azuriraj broj studenata koji su polozili
when matched then
    update
    set student=br
--inace ubaci broj studenata koji su polozili za taj predmet
when not matched then
     insert
     values(idpredmeta,br);