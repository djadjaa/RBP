--Izdvojiti identifikatore predmeta za koje je ispit prijavilo više od 50 različitih studenata

select IDPREDMETA, count(distinct i.INDEKS) brprijavljenih
from da.PREDMET p join da.ISPIT i on p.id = i.IDPREDMETA
group by IDPREDMETA
having count(distinct i.indeks)>50