/*
uslovi:
-svi imaju manji br espb
-ne postoji predmet sa vecim br espb

na ovaj nacin izdvajamo predmete sa najvecim brojem espb
*/

select *
from da.predmet p1
where p1.espb >= ALL(select p2.espb
                    from da.predmet)
--umesto p1.espb >= (2,2,2,6,6,7,8,12,30)

--Uslov sa ALL će biti zadovoljen samo ako se poređena vrednost odnosi prema svim vrednostima u rezultatu podupita.