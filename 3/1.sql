--podupit - upit unutar upita

/*
bez podupita!!

select p.naziv
from da.predmet p join da.ispit i on i.idpredmeta = p.id
where indeks = 20170022 and status = 'o'
*/

--sa podupitom
select p.naziv
from da.predmet p
where p.id in (select idpredmeta
                from da.ispit i
                where indeks = 20270022 and status='o');

/*ili

select p.naziv
from da.predmet p
where 20170022 in (select indeks
                from da.ispit i
                where idpredmeta = p.id and status='o')

*/

--izdvojice se indeks za svaki ispit tako da je polozio i proveravamo da li je odredjeni indeks u tom skupu