--Korišćenjem agregatnih funkcija, pronaći podatke o predmetima sa najvećim broj espb bodova.

select p.NAZIV, p.ESPB, p.OZNAKA
from da.PREDMET p
where p.espb = (select max(p.ESPB)
                from da.PREDMET p)