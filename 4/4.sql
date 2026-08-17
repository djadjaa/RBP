select  indeks
from da.DOSIJE
where MESTORODJENJA like 'Beograd%'

except 

select  indeks
from da.ISPIT i
where ocena=10 and status='o'