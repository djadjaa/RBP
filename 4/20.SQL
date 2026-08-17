--Ako je predmetima potrebno uvećati broj espb bodova za 20% prikazati koliko će svaki predmet imati espb bodova nakon uvećanja.
-- Uvećani broj bodova prikazati sa dve decimale.

SELECT OZNAKA, NAZIV,
DECIMAL(ESPB*1.2, 4, 2) UVECANO

/*
Vraća decimalnu reprezentaciju x, pri čemu y predstavlja ukupan broj cifara, a z broj mesta iza decimalnog zareza
 s tim da y mora da bude > x
*/
FROM DA.PREDMET;