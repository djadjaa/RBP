CREATE TABLE upis_na_fakultet(
    id int not null primary key, --primarni kljuc
    -- Jedinstveni podatak u okviru jednog sloga po kome je moguće prepoznati ceo slog (na slikama - red u tabeli)
    idprograma int not null, --not null - obavezna vr; referise na tabelu stud program
    ime varchar(50) not null,
    prezime varchar(50) not null,
    mestorodjenja varchar(50),
    imejl varchar(50) null,
    pol char CHECK(pol in ('m','z')),
    bodovi float CHECK ( bodovi between 0 and 100 ),
    datumprijave date,
    --primary key (id,idprograma) neophodno je definisati ovako primarni kljuc ako imamo vise atributa

    --constraint pk_upis primary key (id),

    constraint program_fk
    foreign key (idprograma) REFERENCES DA.STUDIJSKIPROGRAM (ID)
);

create unique index imejl_unique  --ovaj atribut moze biti jedinstven ili null
    on upis_na_fakultet(case when imejl is not null then imejl end);

--ne moze se ubaciti element koji se ne nalazi u podskupu
select *
from upis_na_fakultet;
insert into upis_na_fakultet (id, idprograma, ime, prezime, mestorodjenja, imejl, pol, bodovi, datumprijave)
values (1,103,'Kristina','Anic','BG',null,'z',null,null)