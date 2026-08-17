--2)Izdvojiti podatke o studentu koji je predmet, koji u nazivu na 4. i 5. poziciji sadrži nisku 'gr' i koji ima između 5 i 10
--espb bodova, polagao dva puta u roku od 20 dana.
-- Izdvojiti naziv predmeta, indeks studenta koji je polagao predmet i broj dana između ispita.
-- Kolonu sa brojem dana između ispita nazvati 'Broj dana'.

--Izdvojiti naziv predmeta, indeks studenta koji je polagao predmet i broj dana između ispita.
select p.naziv, i1.indeks, (VALUES ABS(DAYS_BETWEEN(DATE(I1.DATPOLAGANJA),DATE(I2.DATPOLAGANJA)))) as "brdana"
--spajanje
from da.ispit i1 join da.ispit i2 on i1.INDEKS = i2.INDEKS and i1.IDPREDMETA = i2.IDPREDMETA
                 join da.PREDMET p on p.ID = i1.IDPREDMETA
--uslov je da su polozeni
where i1.status = 'o' and i2.status = 'o'
  --predmet, koji u nazivu na 4. i 5. poziciji sadrži nisku 'gr'
                      and p.naziv like '___gr%'
  --koji ima između 5 i 10 espb poena
                      and p.ESPB between 5 and 10
  --polagao dva puta u roku od 20 dana.
                      and i1.DATPOLAGANJA <> i2.DATPOLAGANJA
                      and (VALUES ABS(DAYS_BETWEEN(DATE(I1.DATPOLAGANJA),DATE(I2.DATPOLAGANJA)))) <= 20
