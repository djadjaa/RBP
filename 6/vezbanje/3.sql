/*
Izdvojiti predmet koji je polagan u samo jednom ispitnom roku.
Izdvojiti naziv ispitnog roka, naziv predmeta, indeks,
ime i prezime studenta koji je polagao taj predmet u tom ispitnom roku.
*/

--izdvajamo predmete koje su studenti polagali u samo jednom ispitnom roku
--npr lazar lazic je polagao analizu 1 iskljucivo u jan1ps, uzimamo je u obzir nbt je l polozio ili ne


--Izdvojiti naziv ispitnog roka, naziv predmeta, indeks,
--ime i prezime studenta koji je polagao taj predmet u tom ispitnom roku.
select ir.NAZIV,p.NAZIV,d.IME, d.PREZIME
from da.ISPITNIROK ir join da.ISPIT i on ir.SKGODINA = i.SKGODINA and ir.OZNAKAROKA = i.OZNAKAROKA
                      join da.DOSIJE d on d.INDEKS = i.INDEKS
                      join da.PREDMET p on p.ID = i.IDPREDMETA
where i.status not in ('p','n') --student je polozio ispit ako je status = 'o' a ispit je polagao ako status not in (p,n)
--Izdvojiti predmet koji je polagan u samo jednom ispitnom roku:
and i.IDPREDMETA in (select i.IDPREDMETA
                     from da.ISPIT
                     where i.status not in ('p','n')
                     group by IDPREDMETA
                     having count(distinct OZNAKAROKA || SKGODINA) = 1)