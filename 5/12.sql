select i.INDEKS, month(i.DATPOLAGANJA) mesec ,monthname(i.DATPOLAGANJA) imemeseca, count(*) brpolozenihispita
from da.ISPIT i
where ocena>5 and status='o'
group by i.INDEKS, month(i.DATPOLAGANJA), monthname(i.DATPOLAGANJA)
having count(*) > 2
order by i.indeks, month(i.DATPOLAGANJA)