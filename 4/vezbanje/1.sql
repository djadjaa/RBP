/*
Izdvojiti ime i prezime studenata za koga važi da postoji student koji je rođen 
u istom mestu i koji je godinu dana ranije upisao fakultet.
*/

/*
select d1.ime, d1.prezime, d1.MESTORODJENJA, d1.DATUPISA
from da.DOSIJE d1
where d1.MESTORODJENJA like 'Beograd%'
   and exists (select *
           from da.DOSIJE d2
            where d2.MESTORODJENJA = d1.MESTORODJENJA
            /*and current_date - d2.DATUPISA = 10000
              ovako bismo izracunali da je student upisao faks pre godinu dana, ali posto je poslednji student upisao
              2020e godine, nemamo nijednog takvog studenta
              */);*/

--izdvajamo razlicite studente
select distinct d1.ime, d1.prezime
from da.dosije d1 join da.dosije d2 on d1.MESTORODJENJA=d2.MESTORODJENJA and year(d1.DATUPISA) = year(d1.DATUPISA)+1;
