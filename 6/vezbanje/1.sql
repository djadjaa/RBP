/*
Za svaki smer na kome studiraju studenti pronaći studenta
koji ima najviše položenih espb bodova.
Izdvojiti naziv smera, indeks, ime i prezime studenta i broj položenih bodova.
*/

with polozeno_pomocnatabela as (
    select INDEKS,sum(ESPB) priznatiespb
    from da.PRIZNATISPIT
    group by INDEKS
)
select naziv,d.INDEKS,ime,prezime,priznatiespb
from da.STUDIJSKIPROGRAM sp join da.dosije d on sp.ID = d.IDPROGRAMA
                            join polozeno_pomocnatabela p on p.INDEKS = d.INDEKS
--mozemo vise stavki da proverimo da li ispunjavaju upit:
where (IDPROGRAMA,priznatiespb) in (
    select IDPROGRAMA,max(priznatiespb) maxpriznatiespb
    from da.dosije d join polozeno_pomocnatabela p on p.INDEKS = d.INDEKS
    group by IDPROGRAMA
    );

/*
pojavice se duplikati jer:
-ne mozemo postaviti distinct pored agregatnih funkcija
-gledamo po idprogramu a ne nazivu jer imamo osnovne,master i doktorske studije
*/


/*
pseudokod:

with pomocna(smer,indeks,imeprezime,brojespb) as (
    select sp.NAZIV, d.indeks, d.IME || ' ' || d.PREZIME as "ime i prezime",
           sum(
                case
                    when ocena>5 and status='o' then espb
                else 0
                end
           ) brojpolozenihespb
    from da.DOSIJE d join da.STUDIJSKIPROGRAM sp on d.IDPROGRAMA = sp.ID
                     join da.ISPIT i on d.INDEKS = i.INDEKS
                     join da.PREDMET p on p.id = i.IDPREDMETA
    group by sp.NAZIV, d.indeks, d.IME, d.PREZIME
),
    maksimum (smer, maxespb) as (
        select p.smer, max(brojespb) as maxespb
        from pomocna p
        group by p.smer
    )
select distinct p.smer, p.indeks, p.imeprezime, m.maxespb
from pomocna p join maksimum m on p.smer = m.smer
group by p.smer, p.indeks, p.imeprezime, m.maxespb
*/