/**
  Predmeti se kategorišu kao laki ukoliko nose manje od 6 bodova, kao teški ukoliko nose više od 8 bodova, inače su srednje teški.
  Prebrojati koliko predmeta pripada kojoj kategoriji. Izdvojiti kategoriju i broj predmeta iz te kategorije.
 */

/*

select id,naziv
    case
        when espb>8 then 'tezak'
        when ESPB<6 then 'lak'
        else 'srednje tezak'
     end kategorija, count(*) brpredmeta
 from da.PREDMET
 group by case
        when espb>8 then 'tezak'
        when ESPB<6 then 'lak'
        else 'srednje tezak'
     end --grupisemo po kategoriji, mormao ovako jer se kod izvrsava odozdo ka gore te ne prepoznaje kategoriju

*/


--zelimo da ovaj deo koda grupisemo u privremnu tabelu


with pomocna as(select id,
    case
        when espb>8 then 'tezak'
        when ESPB<6 then 'lak'
        else 'srednje tezak'
     end as kategorija--, count(*) brpredmeta
 from da.PREDMET)
select kategorija, count(*) brtakvihpredmeta
from pomocna
group by kategorija
