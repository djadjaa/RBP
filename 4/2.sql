--Izdvojiti indekse studenata koji su rođeni u Beogradu i imaju ocenu 10. Rezultat urediti u opadajućem poretku.

select indeks
from da.DOSIJE
where MESTORODJENJA like 'Beograd%'

intersect

select indeks
from da.ISPIT
where ocena = 10

order by indeks desc