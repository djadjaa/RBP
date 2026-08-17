/*
da li postoji ispit sa tim idjem i da li ga je student 22/2017 polozio ?

exists kvantifikator posmatra samo redove (ugl sve)

dakle, da li postoji bilo kakav red koji ispunjaca uslov u podupitu
*/

select naziv
from da.predmet
where exists (select *
             from da.ispit as i
             where p.id = i.idpredmeta and
             indeks = 20270022 and
             ocena > 5 and status = 'o'
)