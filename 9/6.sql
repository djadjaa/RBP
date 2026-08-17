create trigger promeni_espb
    before update of espb on da.predmet
    referencing old as o
                new as n
    for each row
    begin atomic
        set n.espb = case
            when o.espb > n.espb
                then o.espb -1
            when o.espb < n.ESPB
                then o.espb+1
            else
                o.espb
            end;
    end;

--unos
insert into da.predmet(id,oznaka,naziv,espb)
values(5000,'X','X',4);

--azuriranje:
update da.PREDMET
set espb=10
where id=5000;

--ispis
select *
from da.PREDMET
where ID=5000;

--azuriranje
update da.PREDMET
set espb=1
where id=5000;

--ispis
select *
from da.PREDMET
where id=5000;

drop trigger promeni_espb;