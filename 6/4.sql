/*
Za svaki predmet izdvojiti identifikator i broj različitih studenata koji su ga polagali.
Uz identifikatore predmeta koje niko nije polagao izdvojiti 0.
*/

/*
NACINI !!!
1)
select IDPREDMETA, count(distinct indeks)
from da.ISPIT i
where status not in ('p', 'n')
group by IDPREDMETA

union

--posebna tabela gde studenti nisu polagali predmete,zato je count kolona pod 0
select p.id,0
from da.PREDMET p
where not exists(select *
             from da.ISPIT i1
             where i1.IDPREDMETA = p.id and STATUS not in ('p', 'n'))

 */

/*
2)
select p.id, naziv, count(distinct indeks)
from da.PREDMET p left join da.ISPIT i on p.id = i.IDPREDMETA and i.STATUS not in ('p','n')
--where i.STATUS not in ('p', 'n')
group by p.id,naziv--sve sto ide u group by mora i u select
*/

/*
3)
with polaganipredmeti as (select i.IDPREDMETA sifra, count(distinct indeks) studenti
            from da.ISPIT i
            where i.STATUS not in ('p', 'n')
            group by i.IDPREDMETA)
select p.NAZIV,
       case
           when p.id in (select sifra
                         from polaganipredmeti)
           then (select studenti
                 from polaganipredmeti
                 where polaganipredmeti.sifra = p.ID)
           else 0
       end
from da.PREDMET p
*/
--4)
with polaganipredmeti as (select i.IDPREDMETA sifra, count(distinct indeks) studenti
            from da.ISPIT i
            where i.STATUS not in ('p', 'n')
            group by i.IDPREDMETA)
select p.NAZIV, COALESCE(studenti,0)
from da.PREDMET p left Join polaganipredmeti on p.id = polaganipredmeti.sifra --radimo left join ako nije polagan ispisemo 0 preko coalesce jer je null