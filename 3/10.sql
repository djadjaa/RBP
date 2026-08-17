SELECT *
FROM DA.DOSIJE
WHERE DATDIPLOMIRANJA IS NOT NULL AND DATDIPLOMIRANJA <= ALL (
SELECT DATDIPLOMIRANJA
FROM DA.DOSIJE
WHERE DATDIPLOMIRANJA IS NOT NULL
);

/*
select *
from da.dosije d1
where d1.datdiplomiranja is not null and (d1.datdiplomiranja) not exists(select *
                                                    from da.dosije d2
                                                    where d2.datdiplomiranja is not null);
*/