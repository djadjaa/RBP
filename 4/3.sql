--Izdvojiti indekse studenata koji imaju ocenu 8 i imaju ocenu 10. Rezultat urediti u opadajućem poretku.

select indeks
from da.ISPIT
where ocena = 8

intersect

select indeks
from da.ISPIT
where ocena = 10

order by indeks desc