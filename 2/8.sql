select p1.OZNAKA,p2.OZNAKA,p1.ESPB
from da.PREDMET p1 join da.PREDMET p2 /*spajamo parove*/
    on p1.ESPB = p2.ESPB
where p1.ID < p2.ID /*uklanjaje duplikata: desava se da bude:

p1,100,p2,101,8
.
..
.
p2,100,p1,101,8

cilj nam je da mergujemo podatke*/