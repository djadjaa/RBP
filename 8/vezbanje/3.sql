create function inicijali(indeks1 integer)
returns varchar(2)
return
    case
        --ako nemamo indeks u dosijeu onda je XX
        when indeks1 not in (
            select d.indeks
            from da.dosije d
            ) then 'XX'
        else
            --inace odvajamo pocetno slovo imena i prezimena
            (select substr(ime,1,1)||substr(prezime,1,1)
             from da.dosije d
             where d.indeks = indeks1)
        end

--testiranje
SELECT INDEKS,INICIJALI(INDEKS) AS INICIJALI FROM DA.DOSIJE; --izbacuje inicijale za sve studente
SELECT INDEKS,INICIJALI(INDEKS) AS INICIJALI FROM DA.DOSIJE WHERE INDEKS =  20150001;--inicijali samo za jednog
VALUES INICIJALI(123);--drugi nacin za poziv funkcije koji daje inicijale samo za jednog
