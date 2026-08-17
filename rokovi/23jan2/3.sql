create table student_mentor (
    student integer not null primary key,
    mentor integer,
    datumpocetka date,
    komentar varchar(200),

    foreign key fk (mentor) references da.dosije
);

create function generisi_komentar(i integer)
returns varchar(200)
return
    --ako student nije diplomirao
    case when i in (
        select d.indeks
        from da.dosije d
        where DATDIPLOMIRANJA is not null
        ) then
        (select d.ime || ' ' || d.prezime || ' je diplomirao sa prosekom ' || decimal(avg(i1.ocena*1.0),4,2)
         from da.DOSIJE d
         join da.ispit i1 on d.INDEKS = i1.INDEKS
                        and i1.STATUS = 'o'
                        and i1.OCENA > 5
         where d.indeks = i
         group by ime,PREZIME,d.INDEKS
         )
        else '-' end;

values generisi_komentar(20150090);

create function generisi_komentar2(i integer)
returns varchar(200)
return
    case when i in (
        select d.indeks
        from da.DOSIJE d
        where DATDIPLOMIRANJA is not null
    ) then
    (select
         (case when pol = 'm' then 'Student ' else 'Studentkinja ' end)
        || d.ime || ' ' || d.prezime || ' ima zvanje ' || sp.zvanje
     from da.DOSIJE d
     join da.STUDIJSKIPROGRAM sp on sp.id = d.IDPROGRAMA
     where d.indeks = i
     )
else 'Student ne postoji ili nije diplomirao' end;

values generisi_komentar2(20150090);

--ubacujemo one koji nisu diplomirali na osnovnim
--i spajamo ih sa student mentorom(koji je na masteru)
-- student je indeks studenta, a mentor je indeks mentora
insert into student_mentor(student, mentor, datumpocetka)
with mntr as (
    select d.idprograma, sp.naziv smer, min(indeks) mentorindeks
    from da.dosije d join da.STUDIJSKIPROGRAM sp
                        on sp.id = d.IDPROGRAMA
                                and sp.IDNIVOA = 2
    where datdiplomiranja is not null
    group by idprograma, sp.naziv
)
--indeks studenta, indeks mentora, jucerasnji dan
select d.indeks, mntr.mentorindeks, current date - 1 day
from da.DOSIJE d
join da.STUDIJSKIPROGRAM sp on sp.id = d.IDPROGRAMA
join mntr on sp.NAZIV = mntr.smer
where d.DATDIPLOMIRANJA is null and sp.IDNIVOA = 1; --student nije diplomirao i na osnovnim studijama je



--ubacujemo one na masteru koji nisu diplomirali
--i spajamo ih sa student mentorom (koji je na doktorskim)
insert into student_mentor(student, mentor, datumpocetka)
with mntr as (
    select d.idprograma, sp.naziv smer, min(indeks) mentorindeks
    from da.dosije d join da.STUDIJSKIPROGRAM sp
                        on sp.id = d.IDPROGRAMA
                                and sp.IDNIVOA = 3
    where datdiplomiranja is not null
    group by idprograma, sp.naziv
)
--indeks studenta, indeks mentora, jucerasnji dan
select d.indeks, mntr.mentorindeks, current date + 1 day
from da.DOSIJE d
join da.STUDIJSKIPROGRAM sp on sp.id = d.IDPROGRAMA
join mntr on sp.NAZIV = mntr.smer
where d.DATDIPLOMIRANJA is null and sp.IDNIVOA = 2; --student nije diplomirao i na

--posto imamo vise slucajeva, radimo merge
merge into student_mentor sm
    --biramo onog mentora koji ima isto mesto (ili pol) kao student
    --mentor je diplomirao, student ne
using (
    --indeks studenta, datum upisa studenta, njegov mentor
    select d.indeks, d.datupisa, min(m.indeks) mentor
    from da.dosije d
    join da.dosije m on d.IDPROGRAMA = m.IDPROGRAMA
                    and d.MESTORODJENJA = m.MESTORODJENJA --d.pol = m.pol
    where d.DATDIPLOMIRANJA is null and m.DATDIPLOMIRANJA is not null
    ) mntr
on sm.student = mntr.INDEKS --uslov poklapanja (primary key)
--menjamo postojece redove
when matched then
    update
    set komentar = generisi_komentar(mntr.INDEKS)
--ubacujemo vrednosti ukoliko nema
when not matched then
    insert(student, mentor, datumpocetka)
    values(mntr.indeks, mntr.mentor, mntr.DATUPISA - 7 days) --ili + 7 days

--brisanje TODO