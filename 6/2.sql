
/*
SELECT INDEKS,sum(ESPB),count(*)
FROM DA.ISPIT I JOIN DA.PREDMET P
ON I.IDPREDMETA = P.ID
WHERE OCENA>5 AND STATUS='o'
GROUP BY INDEKS
HAVING sum(ESPB)>10
*/
with pomocna as (SELECT INDEKS,sum(ESPB) suma
        FROM DA.ISPIT I JOIN DA.PREDMET P
        ON I.IDPREDMETA = P.ID
        WHERE OCENA>5 AND STATUS='o'
        GROUP BY INDEKS
        HAVING sum(ESPB)>10)
select count(*)
from pomocna
where suma>10;

--count * vraca br redova
