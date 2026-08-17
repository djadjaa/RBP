select d.indeks
from da.dosije d
where MESTORODJENJA like 'Beograd%';

union all--spaja dve tabele (operator za join in ... on)

select  indeks
from da.ISPIT i
where ocena=10 and status='o'