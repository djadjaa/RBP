select *
from da.PREDMET p
--izdvajamo espbove koji su veci od prosecnog br espb poena
where p.ESPB > (select avg(cast(espb as decimal))
                from da.PREDMET) --avg je prosek espb poena, cast je pretvaranje (isto sto i espb*1.0)