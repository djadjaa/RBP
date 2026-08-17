--Za sve ispite koji su održani u poslednjih 5 godina izračunati koliko je godina, meseci i dana prošlo od njihovog održavanja.
-- Izdvojiti indeks, naziv predmeta, ocenu, broj godina, broj meseci i broj dana.

select i.INDEKS, p.NAZIV, i.OCENA,
       --koliko je godina meseci i dana proslo od njihovog odrzavanja
        YEARS_BETWEEN(CURRENT_DATE, DATPOLAGANJA) GODINA,
        ceil(MONTHS_BETWEEN(CURRENT_DATE, DATPOLAGANJA)) MESECI, --daje decimalnu vr kao rezultat, stoga zaokruzujemo
        DAYS_BETWEEN(CURRENT_DATE, DATPOLAGANJA) DANA,
        --br godina meseci i dana
        YEAR(CURRENT_DATE - DATPOLAGANJA) GODINA,
        MONTH(CURRENT_DATE - DATPOLAGANJA) MESECI,
        DAY(CURRENT_DATE - DATPOLAGANJA) DANA
from da.ISPIT i join da.PREDMET p on p.id = i.IDPREDMETA
where current_date - DATPOLAGANJA <= 50000