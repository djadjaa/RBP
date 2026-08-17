CREATE TABLE upis_na_fakultet(
    id int not null primary key, --primarni kljuc
    -- Jedinstveni podatak u okviru jednog sloga po kome je moguće prepoznati ceo slog (na slikama - red u tabeli)
    idprograma int not null, --not null - obavezna vr; referise na tabelu stud program
    ime varchar(50) not null,
    prezime varchar(50) not null,
    mestorodjenja varchar(50),
   -- imejl varchar(50),
    pol char CHECK(pol in ('m','z')),
    bodovi float CHECK ( bodovi between 0 and 100 ),
    datumprijave date,
    --primary key (id,idprograma) neophodno je definisati ovako primarni kljuc ako imamo vise atributa
    foreign key program_fk (idprograma) REFERENCES DA.STUDIJSKIPROGRAM (ID),
    --constraint imejl_unique unique (imejl) --ovaj atribut moze biti jedinstven ili null
);
--ne moze se ubaciti element koji se ne nalazi u podskupu
select *
from upis_na_fakultet;
insert into upis_na_fakultet
values (6,103,'Kristina','Anic','BG','Z',null,null)

ALTER TABLE upis_na_fakultet
drop column mestorodjenja; --delete brise podatke a drop strukturu
--mozemo i add

--db2 reorg table da.upis_na_fakultet  u terminalu !! (ako iskoci error 7)