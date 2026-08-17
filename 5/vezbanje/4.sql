/*
Za svaki ispitni rok izdvojiti predmet koji su u tom ispitnom roku studenti položili sa najvećom prosečnom ocenom.
Izdvojiti naziv ispitnog roka, naziv predmeta sa najvećom prosečnom ocenom i najveću prosečnu ocenu
*/

--prvi nacin
select p.NAZIV, ir.NAZIV, decimal(avg(i.ocena*1.0),4,2) prosek
from da.ISPITNIROK ir join da.ISPIT i on ir.OZNAKAROKA = i.OZNAKAROKA and ir.SKGODINA=i.SKGODINA
    join da.PREDMET p on p.ID=i.IDPREDMETA
where status='o' and ocena>5
group by p.NAZIV, ir.NAZIV
--uslov za grupisanje (da je prosek najveci)
having avg(i.OCENA*1.0) = (select max(prosecnaocena)
                           --podupit za prosecnu ocenu
                           --moramo na ovakav nacin jer agregatna fja ne prima agregatnu funkciju kao argument
/*
ne mozemo avg(max()) jer ce se to primenjivati na svaku vrstu obe fje
a nama treba da za svaki predmet odredimo prosecnu ocenu po ispitnim rokovima pa tek onda od svih njih da uzmemo maksimalni prosek
ako stavimo max(avg()) avg ce nam vratiti samo jednu vrednost za predmet/rok koji trentno obradjujemo i onda max nema odakle da bira tj ima samo tu jednu vrednost*/
                           from (
                               select ir1.OZNAKAROKA, p1.id, avg(i1.ocena*1.0) as prosecnaocena
                               from da.ISPITNIROK ir1 join da.ISPIT i1 on  ir1.OZNAKAROKA = i1.OZNAKAROKA and ir1.SKGODINA=i1.SKGODINA
                               join da.PREDMET p1 on p1.id = i1.IDPREDMETA
                               group by ir1.OZNAKAROKA, p1.id
                                )
                           );

--drugi nacin
/*
Za svaki ispitni rok izdvojiti predmet koji su u tom ispitnom roku studenti položili sa najvećom prosečnom ocenom.
Izdvojiti naziv ispitnog roka, naziv predmeta sa najvećom prosečnom ocenom i najveću prosečnu ocenu

#TODO
*/
with polozeniispit (nr,np,avgocena) as (
    --izdvajamo naziv ispitnog roka, naziv predmeta i prosek
    select ir.naziv, p.naziv, decimal(avg(i.OCENA+0.0),4,2) as avgocena
    from da.ISPITNIROK ir join da.ISPIT i on ir.OZNAKAROKA = i.OZNAKAROKA
                                                   and ir.SKGODINA = i.SKGODINA
                          join da.PREDMET p on p.id = i.IDPREDMETA
    where ocena>5 and status='o' --uslov da je ispit polozen
    group by ir.naziv, p.naziv, p.id --uzimamo i id predmeta u obzir iako ga ne koristimo da ne bi ocene 3 različita predmeta istog naziva ušle u 1 prosek
)
select polozeniispit.nr, polozeniispit.np, polozeniispit.avgocena
from polozeniispit join (
    select polozeniispit.nr, max(polozeniispit.avgocena) as maxocena
    from polozeniispit
    group by polozeniispit.nr
) as polozeniispit_upit on polozeniispit.nr = polozeniispit_upit.nr and polozeniispit.avgocena = polozeniispit_upit.maxocena;