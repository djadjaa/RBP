create view poslednji_ispit as
    --prvo odvajamo prosek
    with prosek as (
        select indeks, decimal(avg(ocena*1.0),4,2) as pr --pr je prosek
        from da.ISPIT
        where status = 'o' and ocena > 5
        group by indeks
    ),
    --potom poslednji ispit
    poslednji as (
        select p.indeks, max(i.datpolaganja) as pos --pos je datum poslednjeg ispita
        from da.ispit as i
        join prosek as p on i.indeks = p.indeks --pripajamo sa pomocnom tabelom prosek
        where i.status = 'o' and pr > 8 --polozen ispit sa ocenom iznad 8
        group by p.indeks
    )
select ime,prezime,pos,pr
from da.dosije as d
    --indeksi u pomocnim tabelama sluze samo za spajanje i potom ispisivanje rezultata
join poslednji as p on p.indeks = d.indeks
join prosek as pro on d.indeks = pro.indeks