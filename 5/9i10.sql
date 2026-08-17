/*
izdvoj polozene preko having:

select p.naziv,COUNT(case when ocena > 5 and status='o' then 1 else null end) polozilo --else null nije neophodno
from da.ISPIT i join da.PREDMET p on p.id = i.idpredmeta
group by i.IDPREDMETA, p.naziv
having COUNT(case when ocena > 5 and status='o' then 1 else null end)>50
*/

select p.naziv,COUNT(i.indeks) polozilo
from da.ISPIT i right join da.PREDMET p on p.id = i.idpredmeta and ocena>5 and status='o'
group by i.IDPREDMETA, p.naziv