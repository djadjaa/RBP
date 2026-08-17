create table student_info (
    indeks integer,
    mejl varchar(40),
    max_ocena smallint,
    min_ocena smallint,
    aritmeticka_sredina double default 5.0
);

create function mejl_adresa(i integer)
returns varchar(50)
return
    select coalesce(
           lower(d.ime||'.'||d.prezime||'.'||substring(sp.NAZIV,1,1)||sp.IDNIVOA||'@student.matf'),
           'Student ne postoji'
           )
    from da.dosije d join da.STUDIJSKIPROGRAM sp on d.IDPROGRAMA = sp.ID
    where INDEKS = i;

drop function mejl_adresa;

create trigger student_trigger
before insert on student_info
    referencing new as n
    for each row
    -- nisu navedeni ni najmanja ni najveća ocena
    when (n.min_ocena is null and n.max_ocena is null)
         begin atomic
            set n.min_ocena = (
                select min(ocena)
                from da.ISPIT
                where indeks = n.indeks
                and ocena>5
                and STATUS = 'o'
                );
            set n.max_ocena = (
                select max(ocena)
                from da.ISPIT
                where indeks = n.indeks
                and ocena > 5
                and STATUS = 'o'
                );
            set n.aritmeticka_sredina = (n.min_ocena+n.max_ocena)/2.0;
         end; --set terminator @ (umesto ; @)

drop trigger student_trigger;

insert into student_info(indeks, mejl)
select d.INDEKS, mejl_adresa(d.indeks)
from da.dosije d
join da.STUDENTSKISTATUS ss on d.IDSTATUSA = ss.id
where ss.NAZIV = 'Samofinansiranje';

delete from student_info
where max_ocena = min_ocena or aritmeticka_sredina is null;