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