/*
Napisati na SQL-u upit koji za svaki predmet izdvaja studenta koji
je taj predmet položio u poslednjih 5 godina
i 3 meseca. Izdvojiti naziv predmeta i ime i prezime studenta.
Ime i prezime studenta izdvojiti kao jednu nisku i kolonu koja sadrži
ime i prezime studenta nazvati Student.
Ako nijedan student nije položio predmet u zadatom periodu,
umesto imena i prezimena studenta ispisati Nema studenata.
Rezultat urediti prema nazivu predmeta.

*/

/*
select p.naziv, coalesce (d.ime || ' ' || d.prezime, 'Nema studenata') as "Student"
from da.DOSIJE d join da.ISPIT i on d.indeks = i.indeks
                join da.PREDMET p on p.id = i.idpredmeta
where exists (select *
              from da.predmet p join da.ispit i on i.idpredmeta = p.id
              where current_date-i.datpolaganja<=50300)
order by p.naziv;
*/

--radimo left join jer uzimamo u obzir studente ako nisu polozili neki predmet u zadatom periodu
select p.naziv, coalesce (d.ime || ' ' || d.prezime, 'Nema studenata') as "Student"
from da.predmet p left join da.ispit i on p.id=i.IDPREDMETA
                  left join da.dosije d on d.INDEKS=i.INDEKS
and current_date-i.DATPOLAGANJA <= 50300 and i.status='o' and i.ocena > 5
order by p.naziv;