with uspesnoststudenta as ( select indeks,skgodina,oznakaroka, DECIMAL(COUNT(CASE WHEN OCENA>5 AND STATUS='o' THEN 1 ELSE NULL END) * 1.0/COUNT(*), 5, 2) uspesnost
                            from da.ISPIT
                            group by indeks,skgodina,oznakaroka)
select ime,prezime,naziv,us.uspesnost
from da.DOSIJE d join uspesnoststudenta us on d.INDEKS=us.INDEKS
    join da.ISPITNIROK ir on ir.SKGODINA=us.SKGODINA and ir.OZNAKAROKA = us.SKGODINA
--upit za minimalnu uspesnost
where MESTORODJENJA='Arandjelovac'
and not exists (select *
                from uspesnoststudenta us1
                where us1.indeks <> d.INDEKS
                and us1.OZNAKAROKA = us.OZNAKAROKA
                and us1.SKGODINA = us.SKGODINA
                and us1.uspesnost < us.uspesnost)
AND uspesnost = (select min(uspesnost)
                    from uspesnoststudenta us1
                    where us1.indeks = us.INDEKS
                    );

WITH TMP AS (
SELECT INDEKS, OZNAKAROKA, SKGODINA ,
DECIMAL(COUNT(CASE WHEN OCENA>5 AND STATUS='o' THEN 1 ELSE NULL END) * 1.0/COUNT(*), 5, 2) PROLAZNOST
FROM DA.ISPIT
GROUP BY SKGODINA, OZNAKAROKA, INDEKS
)
SELECT IME, PREZIME, NAZIV, P.PROLAZNOST
FROM TMP P JOIN DA.DOSIJE D
ON P.INDEKS = D.INDEKS
JOIN DA.ISPITNIROK IR
ON IR.SKGODINA = P.SKGODINA AND IR.OZNAKAROKA = P.OZNAKAROKA
WHERE MESTORODJENJA = 'Arandjelovac'
AND NOT EXISTS(
SELECT *
FROM TMP P1
WHERE P1.INDEKS<>D.INDEKS AND
P.OZNAKAROKA=P1.OZNAKAROKA AND P.SKGODINA=P1.SKGODINA AND
P1.PROLAZNOST < P.PROLAZNOST
)
AND PROLAZNOST = (
SELECT MIN(PROLAZNOST)
FROM TMP P1
WHERE P.INDEKS = P1.INDEKS
);