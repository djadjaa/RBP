--Izdvojiti parove studenata koji su rođeni u istom mestu. Izdvojiti indekse studenata.

select s1.INDEKS, s2.INDEKS, s1.MESTORODJENJA
from da.DOSIJE s1 join da.DOSIJE s2 on s1.MESTORODJENJA = s2.MESTORODJENJA and s1.INDEKS < s2.INDEKS