select d.ime,d.prezime, p.naziv --naziv predmeta, ime i prezime studenta
from da.dosije d
--spajanje:
join da.STUDIJSKIPROGRAM sp on d.IDPROGRAMA = sp.id
    join da.NIVOKVALIFIKACIJE nk on sp.IDNIVOA = nk.ID
join da.PREDMETPROGRAMA pp on pp.IDPROGRAMA = d.IDPROGRAMA
    join da.predmet p on p.ID = pp.IDPREDMETA = p.ID
--pretraga
where sp.naziv = 'Informatika'
and nk.NAZIV = 'Osnovne akademske studije'
and year(datupisa) = 2015
and pp.vrsta = 'obavezan'
--ne postoji student koji je polozio obavezne predmete
and not exists(
    select *
    from da.ispit i
    where i.IDPREDMETA = p.id
    and i.INDEKS = d.INDEKS
    and ocena > 5 and status = 'o'
);

--II nacin:
--formiramo pomocnu tabelu
with osnovne_informatika as (
    select sp.id idprograma
    from da.STUDIJSKIPROGRAM sp
    join da.NIVOKVALIFIKACIJE nk on sp.IDNIVOA = nk.id
    where sp.NAZIV = 'Informatika'
    and nk.NAZIV = 'Osnovne akademske studije'
),
studenti_informatike as (
    select d.indeks, d.ime, d.prezime, d.idprograma
    from da.dosije d
        join osnovne_informatika oi on d.IDPROGRAMA = oi.idprograma --pripajamo dve pomocne tabele
    where year(DATUPISA)=2015
)
select d.ime, d.prezime, p.naziv
from studenti_informatike d
join da.PREDMETPROGRAMA pp on pp.IDPROGRAMA = d.IDPROGRAMA
join da.predmet p on p.id = pp.IDPREDMETA
where pp.VRSTA = 'obavezan'
and not exists(
    select *
    from da.ispit i
    where i.IDPREDMETA = p.id
    and i.indeks = d.indeks
    and ocena > 5 and status ='o'
)