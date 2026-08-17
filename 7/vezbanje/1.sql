create table studenti_ispiti (
    indeks integer not null,
    broj_polozenih_ispita integer,
    prosek float,

    primary key (indeks),
    foreign key fk_indeks (indeks) references  da.DOSIJE
);