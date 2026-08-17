--pravi tabelu student_podaci sa kolonama: indeks (tipa integer),
--broj _predmeta (tipa smallint), prosek (tipa float) i datupisa (tipa date);

drop table if exists student_podaci;

create table student_podaci (
    indeks integer,
    broj_predmeta smallint,
    prosek float,
    datupisa date
);

--u tabelu student_podaci unosi indeks, broj položenih predmeta
-- i prosek za studente koji imaju prosek iznad 8 i nisu diplomirali;
-- za studente koji su diplomirali kao broj predmeta uneti vrednost 10,
-- a kao prosek vrednost 10;

insert into student_podaci(indeks, broj_predmeta, prosek)
--prvo unosimo studente, broj polozenih predmeta i prosek za svakog pod uslovom da je
--prosek iznad 8
select indeks, count(*), avg(ocena*1.0)
from da.ispit i
--student koji nije diplomirao
where indeks not in (
    select indeks
    from da.dosije d
    join da.STUDENTSKISTATUS ss on d.IDSTATUSA = ss.ID
    where ss.naziv = 'Diplomirao'
    )
--ali polozio ispit
and ocena>5 and status='o'
group by indeks --grupisemo po indeksu (koristimo avg fju)
having avg(ocena+0.0) >8 --uslov za grupisanje (prosek iznad 8)

union
--potom one koji su polozili 10 predmeta sa prosekom 10.0 + diplomirali
select indeks,10,10
from da.dosije d
join da.STUDENTSKISTATUS ss on d.IDSTATUSA = ss.id
where ss.naziv = 'Diplomirao';

--ažurira tabelu student_podaci tako što studentima o kojima u tabeli postoje podaci i koji su:
--diplomirali ažurira datum upisa na fakultet
--trenutno na budžetu ažurira broj položenih predmeta i prosek;
-- studente koji su ispisani briše iz tabele;
-- unosi podatke o studentima koji nisu ispisani i o njima ne postoje podaci u tabeli student_podaci;
-- uneti indeks, broj položenih predmeta i prosek;

merge into student_podaci sp
    --koristimo pomocnu tabelu koja ce da ima indeks, prosek, br predmeta, status studenta i datum upisa
using (
    select d.indeks, avg(ocena*1.0) prosek, count(*) predmeti, ss.naziv statusstudenta, datupisa datumupisa
    from da.ispit i
    join da.dosije d on i.indeks = d.indeks
    join da.STUDENTSKISTATUS ss on ss.id = d.IDSTATUSA
    where ocena > 5 and status = 'o'
    group by d.indeks, datupisa, ss.naziv
    ) as tmp
on sp.indeks = tmp.indeks --uslov pripajanja ( indeksi)
    --ako su diplomirali azuriramo datum upisa
when matched  and tmp.statusstudenta= 'Diplomirao' then
    update
    set sp.datupisa = tmp.datumupisa
    --ako su na budzetu, azuriramo broj predmeta i prosek
when matched and tmp.statusstudenta='Budzet' then
    update
    set (broj_predmeta, prosek) = (tmp.predmeti, tmp.prosek)
    --ako su se ispisali brisemo ih sa tabele
when matched and lower(tmp.statusstudenta) like '%ispis%' then
    delete
    --ako se nisu ispisali (ni diplomirali) unosimo njihove podatke a nema ih u tabeli
when not matched and lower(tmp.statusstudenta) not like '%ispis%' then
    insert(indeks, broj_predmeta, prosek)
    values(tmp.indeks, tmp.predmeti, tmp.prosek)
else
    ignore;

drop table student_podaci;