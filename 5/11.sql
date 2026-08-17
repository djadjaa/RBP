/*
Za ispitne rokove koji su održani u 2016. godini i u kojima su svi regularno polagani ispiti i položeni,
izdvojiti oznaku roka, broj položenih ispita u tom roku i broj studenata koji su položili ispite u tom roku. */

select OZNAKAROKA,count(*) brpolozenih, count(distinct indeks) brstudenata
from da.ISPIT i
where year(i.DATPOLAGANJA) = 2016 and ocena>5 and status='o'
group by OZNAKAROKA--,year(i.DATPOLAGANJA) having year(i.DATPOLAGANJA)=2016
