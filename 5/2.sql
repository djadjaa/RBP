/*
select *
from da.DOSIJE d --izdvajamo studente takve da su polozili ispit sa 10
where exists(select *
             from da.ISPIT i
             where ocena=10 and status='o' and d.INDEKS = i.INDEKS)
*/

select COUNT(distinct INDEKS)
from DA.ISPIT
where ocena=10 and status='o'