--DROP TABLE IF EXISTS upis_na_fakultet;

CREATE TABLE upis_na_fakultet(
    id int not null primary key GENERATED /*BY DEFAULT*/ALWAYS AS IDENTITY(MINVALUE 1), --primarni kljuc
    -- Jedinstveni podatak u okviru jednog sloga po kome je moguće prepoznati ceo slog (na slikama - red u tabeli)
    idprograma int not null, --not null - obavezna vr; referise na tabelu stud program
    ime varchar(50) not null,
    prezime varchar(50) not null,
    mestorodjenja varchar(50),
    --imejl varchar(50),
    pol char CHECK(pol in ('m','z')),
    bodovi float CHECK ( bodovi between 0 and 100 ),
    datumprijave date,
    --primary key (id,idprograma) neophodno je definisati ovako primarni kljuc ako imamo vise atributa
    foreign key program_fk (idprograma) REFERENCES DA.STUDIJSKIPROGRAM (ID)
    --constraint imejl_unique unique (imejl) --ovaj atribut moze biti jedinstven ili null
);
--ne moze se ubaciti element koji se ne nalazi u podskupu
select *
from upis_na_fakultet;
insert into upis_na_fakultet
values (7,103,'tina','Anic','BG','Z',null,null);

ALTER TABLE upis_na_fakultet
drop column mestorodjenja; --delete brise podatke a drop strukturu
--mozemo i add

alter table upis_na_fakultet
alter column datumprijave SET DEFAULT CURRENT_DATE;

insert into upis_na_fakultet(id,idprograma,prezime,ime,pol) --koje atribute prvo upisujemo
--values (10,103,'dejan','matic','m',null,null)
values(13,103,'matic','sasa','m');

alter table upis_na_fakultet
alter column id SET GENERATED ALWAYS AS IDENTITY(MINVALUE 1);

INSERT INTO upis_na_fakultet(ime,prezime,idprograma,bodovi)
values('zorica','petrovic',103,70);

insert into upis_na_fakultet(ime,prezime,bodovi,idprograma,pol);

select ime,prezime,90,IDPROGRAMA,pol
from da.DOSIJE d JOIN DA.STUDENTSKISTATUS ss on ss.ID = d.IDSTATUSA
where NAZIV like 'Ispis%';

delete from upis_na_fakultet unf;

select *
from upis_na_fakultet;

delete from upis_na_fakultet unf --bez uslova bi se obrisali svi redovi
where exists(select *
             from da.DOSIJE d join da.ISPIT i
             on d.INDEKS = i.INDEKS
             where ocena > 5 and status = 'o'
             and unf.ime = d.ime and unf.prezime = d.prezime);

update upis_na_fakultet
set bodovi = case
                when bodovi*1.0 > 100 then 100
                else bodovi*1.2
            end
--where datumprijave>= current_date - 2 days
where current_date - datumprijave <= 2 and bodovi is not null

update da.DOSIJE
set INDEKS=20172063
where INDEKS=20171063;

SELECT *
FROM UPISGODINE
where INDEKS=20182063;

update UPISGODINE
set INDEKS = 20182063
where INDEKS = 20181063;

create table predmet2 as (select * from predmet) with data; --kopija tabele

update predmet2 p
set espb=(select max(espb) from da.predmet)
where exists(select *
             from da.ispit i join da.dosije d on i.indeks = d.indeks
             where mestorodjenja like 'Beograd%' and i.idpredmeta = p.id and status not in ('p','n'));