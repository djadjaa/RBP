/*
Za svaki ispitni rok koji je održan između 2000/2001. i 2020/2021. školske godine izdvojiti imena dana u kojima su polagani ispiti u tom roku.
Izdvojiti naziv ispitnog roka i ime dana.
Za ispitne rokove u kojima nije polagan nijedan ispit ili je datum polaganja nepoznat umesto dana ispisati 'nije bilo ispita ili je nepoznat datum'.
*/
--za nepoznat datum ispisati poruku u zavisnosti da li ispit nije održan ili je datum nepoznat.

select distinct ir.NAZIV, coalesce(dayname(DATPOLAGANJA),'nepoznat datum')
from da.ISPIT i left join da.ISPITNIROK ir on i.OZNAKAROKA = ir.OZNAKAROKA and i.SKGODINA= ir.SKGODINA
--radimo left join jer proveravamo ujedno da li se ispit odrzao
where i.SKGODINA between 2000 and 2020

union

select distinct ir.naziv,('Nije bilo ispita') --radi isto kao coalesce
from da.ISPITNIROK ir
--ne postoji ispitni rok koji nije odrzan izmedju 2000 i 2020
--da li taj rok postoji:
where not exists(select *
                 from da.ispit i
                 where i.OZNAKAROKA = ir.OZNAKAROKA and i.SKGODINA = ir.SKGODINA)