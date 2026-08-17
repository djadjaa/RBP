SELECT OCENA, NULLIF(OCENA, 5) ocena_preko_NULLIF
FROM DA.ISPIT

--nullif nam ukazuje na to ako je ocena veca od 5 ispisuje se a inace ce biti null (ako je <=5)