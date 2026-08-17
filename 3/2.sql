/*
izdvajamo ocene studenta za predmete koje je polozio i proveravamo da li se nalazi 9 u njemu

select ime,prezime
from da.dosije as d
where 9 in (select ocena
            from da.ispit as i
            where d.indeks = i.indeks
            and status='o');
*/

--izdvojicemo studente koji su dobili 9 i proveravamo da li se jedan od studenata nalazi u tom skupu

select ime, prezime
from da.dosije as d
where indeks in (select indeks
                from da.ispit i
                where ocena=9 and status = 'o'
                );