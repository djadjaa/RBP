--za svaki smer racuna prosecnu ocenu onih koji su diplomirali i onih koji nisu
with tmp as (
    select d.IDPROGRAMA,
           avg(case when DATDIPLOMIRANJA is null then i.ocena*1.0 else null end) bezdiplome,
           avg(case when DATDIPLOMIRANJA is not null then i.OCENA*1.0 else null end) diplomirani,
           sp.NAZIV
    from da.dosije d
    join da.ispit i on d.INDEKS = i.INDEKS
                    and i.OCENA>5
                    and i.STATUS = 'o'
    join da.STUDIJSKIPROGRAM sp on sp.ID = d.IDPROGRAMA
    group by d.IDPROGRAMA, sp.NAZIV
)

--Ukoliko je student diplomirao i ima prosek između 7,5 i 9,0: ako je prosek
--studenta veći od proseka ocena studenata koji su diplomirali na tom smeru
--ispisati Prosek bolji od proseka smera, inače ispisati Smer *ime_smera*
--ima bolji prosek.

select d.indeks, d.ime, d.prezime, avg(i.ocena*1.0) as prosek,
       --ako je prosecna osoba diplomca veca od svih diplomiranih na smeru
       (case when avg(ocena*1.0) > tmp.diplomirani then 'Diplomirao sa visokom ocenom'
        else 'Na smeru ' || tmp.NAZIV || ' je bolji prosek' end) poruka
from da.dosije d
    join tmp on tmp.IDPROGRAMA = d.IDPROGRAMA
--ima polozene ispite (trivijalno)
left join da.ISPIT i on d.INDEKS = i.INDEKS
                and i.OCENA > 5 and i.STATUS = 'o'
--student je diplomirao
where DATDIPLOMIRANJA is not null
--grupisemo po svemu sto imamo po select
group by d.indeks, d.ime, d.prezime, tmp.diplomirani, tmp.NAZIV
--pod uslovom da je prosek diplomca izmedju 7 ipo i 9
having avg(i.ocena*1.0) not between 7.5 and 9.0

union

--Ukoliko student nije diplomirao i položio je 0, 2, 3, 5, 7 ili 9 predmeta:
--ukoliko nema ni jedan položen ispit ispisati Nema ispita (u ovom slučaju
--je prosek -1.0), ukoliko ima bolji prosek od proseka ocena studenata koji
--još uvek nisu diplomirali na tom smeru poruka je Odlično za sad, inače
--moze bolje

select d.INDEKS, d.ime, d.prezime, coalesce(avg(ocena*1.0),5.0),
       --ako nije polozio jos uvek nijedan ispit
       (case when avg(ocena) is null then 'jos nema ispita'
           --ako mu je bolji proske od onih bez diplome
            when avg(ocena*1.0) > tmp.bezdiplome then 'odlicno za sad'
            else 'moze to bolje'
            end) poruka
from da.DOSIJE d
join tmp on tmp.IDPROGRAMA = d.IDPROGRAMA
left join da.ispit i on d.INDEKS = i.INDEKS
                and i.ocena>5
                and i.STATUS='o'
--nemamo diplomce
where DATDIPLOMIRANJA is null
--grupisemo po onom sto nam je pod select
group by d.INDEKS, d.ime, d.prezime, tmp.bezdiplome
--broj ocena <=> broj polozenih predmeta
having count(i.ocena) in (0,2,3,5,7,9)

order by poruka desc;