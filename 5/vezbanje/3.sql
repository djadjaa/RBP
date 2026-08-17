/*
Za svakog studenta koji zadovoljava uslove:

    rođen je u mestu koje u imenu sadrži malo slovo o i malo slovo a
(slovo o se pojavljuje pre slova a)
    prijavio je bar 3 ispita
    najveća ocena sa kojom je položio ispit je 9

Izdvojiti indeks, ime, prezime, mesto rođenja i ime dana u kome je polagao prvi ispit.
Rezultat urediti prema mestu rođenja i indeksu u rastućem poretku.
*/

select d.INDEKS, d.IME, d.PREZIME, d.MESTORODJENJA, dayname(min(datpolaganja),'sr_SR') as "prvi ispit", count(case when status='p' then 1 else 0 end) brprijava, max(OCENA) maksocena
--min(datpolaganja) je nacin kako doci do prvog ispita
from da.DOSIJE d join da.ISPIT i on d.INDEKS = i.INDEKS
where lower(MESTORODJENJA) like '%o%a%' --da bismo izjednacili i preciznije poredili karaktere
and 3 <= (select count(indeks)
          from da.ispit) --brojimo koliko prijava; moramo na ovakav nacin jer agregatne funkcije moraju biti iskljucivo pod select i having
group by d.INDEKS, d.IME, d.PREZIME, d.MESTORODJENJA
having max(case when status='o' then ocena else null end)=9 --maksimalna ocena mora biti 9
order by MESTORODJENJA, INDEKS;


/*
select d.INDEKS, d.IME, d.PREZIME, d.MESTORODJENJA, dayname(min(datpolaganja),'sr_SR') as "prvi ispit", count(case when status='p' then 1 else 0 end) brprijava, max(OCENA) maksocena
--min(datpolaganja) je nacin kako doci do prvog ispita
from da.DOSIJE d join da.ISPIT i on d.INDEKS = i.INDEKS
where lower(MESTORODJENJA) like '%o%a%' --da bismo izjednacili i preciznije poredili karaktere
group by d.INDEKS, d.IME, d.PREZIME, d.MESTORODJENJA
having count(case when status='p' then 1 else 0 end) >= 3 and max(OCENA)=9
order by MESTORODJENJA, INDEKS;*/