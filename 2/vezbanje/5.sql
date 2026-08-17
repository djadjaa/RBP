/*
Za svaki predmet izdvojiti podatke o ispitnim rokovima u kojima je predmet poništen.
Izdvojiti naziv predmeta i naziv ispitnog roka.
Izdvojiti podatke i o predmetima čiji nijedan ispit nije poništen.
Upit napisati tako da nema ponavljanja redova u rezultatu.
*/

select distinct p.NAZIV, ir.NAZIV --, i.STATUS
from da.PREDMET p join da.ISPIT i on p.ID = i.IDPREDMETA
                  join da.ISPITNIROK ir on i.OZNAKAROKA = ir.OZNAKAROKA
where status <> 'x' --u prethodnom primeru smo odradili ako je predmet ponisten, u ovom ako nije