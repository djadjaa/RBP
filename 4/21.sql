select NAZIV, espb "Stari poeni", decimal(ceil(ESPB*1.2),4,2) "Novi poeni"
from da.PREDMET
where ESPB*1.2>8