select NAZIV,ESPB,
       case
        when ESPB >15 then '1 kategorija'
        when ESPB > 10 then '2 kategorija'
        else '3 kategorija'
        end "Kategorija"
from da.PREDMET p