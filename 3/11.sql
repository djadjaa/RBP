select *
from da.DOSIJE d1
where d1.DATDIPLOMIRANJA is not null and d1.DATDIPLOMIRANJA > ANY(
    select d2.DATDIPLOMIRANJA
    from da.DOSIJE d2
    where d2.DATDIPLOMIRANJA is not null
    );
--Uslov je zadovoljen ako je X jednako nekoj vrednosti koju vraća podupit. Mogu se koristi i ostali operatori.
--some = any !!! oni su ekvivalentni i svejedno je sta cemo staviti