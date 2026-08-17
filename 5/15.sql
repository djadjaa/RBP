/*
Izdvojiti parove studenata čija imena počinju na slovo M
i za koje važi da su bar dva ista predmeta položili u istom ispitnom roku.
*/

select distinct d1.indeks, d1.ime, d1.prezime, d2.indeks, d2.ime, d2.prezime
from da.dosije d1
    --parovi studenata
    join da.dosije d2 on d1.ime like 'M%'and d2.ime like 'M%'
    and d1.indeks < d2.indeks --inace bi se poredili sa samim sobom sto ne zelimo
    join da.ispit i1 on d1.indeks = i1.indeks and i1.ocena>5 and i1.status = 'o'
    join da.ispit i2 on d2.indeks = i2.indeks and i2.ocena>5 and i2.STATUS='o'
    --pripajanje ispita
    and i1.IDPREDMETA = i2.IDPREDMETA
    and i1.OZNAKAROKA = i2.OZNAKAROKA
    and i1.SKGODINA = i2.SKGODINA
group by d1.indeks, d1.ime, d1.prezime, d2.indeks, d2.ime, d2.prezime
having count(*)>=2
/*
SELECT DISTINCT D1.INDEKS, D1.IME, D1.PREZIME, D2.INDEKS, D2.IME, D2.PREZIME
FROM DA.DOSIJE D1 JOIN DA.DOSIJE D2
ON D1.IME LIKE 'M%' AND D2.IME LIKE 'M%' AND D1.INDEKS < D2.INDEKS
JOIN DA.ISPIT I1
ON D1.INDEKS=I1.INDEKS AND I1.OCENA>5 AND I1.STATUS='o'
JOIN DA.ISPIT I2
ON D2.INDEKS=I2.INDEKS AND I2.OCENA>5 AND I2.STATUS='o'
AND I1.IDPREDMETA = I2.IDPREDMETA AND I1.OZNAKAROKA=I2.OZNAKAROKA AND I1.SKGODINA=I2.SKGODINA
GROUP BY D1.INDEKS, D1.IME, D1.PREZIME, D2.INDEKS, D2.IME, D2.PREZIME
HAVING COUNT(*)>=2;*/