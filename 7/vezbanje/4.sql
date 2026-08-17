create table studenti_ispiti (
    indeks integer not null,
    broj_polozenih_ispita integer,
    prosek float,

    primary key (indeks),
    foreign key fk_indeks (indeks) references  da.DOSIJE
);

alter table studenti_ispiti
add column broj_prijavljenih_ispita int;

alter table studenti_ispiti
add constraint ogranicenje_bodova check (studenti_ispiti.broj_prijavljenih_ispita >= studenti_ispiti.broj_polozenih_ispita);

insert into studenti_ispiti
(indeks, broj_polozenih_ispita, prosek, broj_prijavljenih_ispita)
--koristimo pomocne/privremene tabele:
with polozeni as (
    select indeks, count(idpredmeta) as polozen
    from da.ISPIT
    where status = 'o' and ocena > 5
    group by indeks
),
proseci as (
    select indeks, decimal(avg(ocena*1.0),4,2) as prosek
    from da.ispit
    where status = 'o' and ocena>5
    group by indeks
),
prijavljeni as (
    select indeks, count(idpredmeta) as prijavljen
    from da.ispit
    where status not in ('p','n')
    group by indeks
)

select distinct po.indeks,polozen,prosek,prijavljen
from polozeni as po
join proseci as pr on po.indeks = pr.indeks
join prijavljeni as pi on po.INDEKS = pi.INDEKS;

--ubacujemo one koje nisu nista polagali
insert into studenti_ispiti
(indeks, broj_polozenih_ispita, prosek, broj_prijavljenih_ispita)
select distinct indeks, null,null,null
from da.dosije
--ne postoji student koji nije polagao ispite (svaki student je polagao ispite)
where indeks not in(
    select indeks as prijavljen
    from da.ISPIT
    where status not in('p','n')
    );