/*
Za svaki predmet izdvojiti podatke o ispitnim rokovima u kojima je predmet poništen.
Izdvojiti naziv predmeta, školsku godinu u kojoj je održan ispitni rok i oznaku roka.

Izdvojiti podatke i o predmetima čiji nijedan ispit nije poništen.
Upit napisati tako da nema ponavljanja redova u rezultatu.
*/

select distinct p.NAZIV, i.SKGODINA, i.OZNAKAROKA --, i.STATUS
from da.PREDMET p join da.ISPIT i on p.ID= i.IDPREDMETA
where status = 'x' --ako nijedan ispit nije ponisten onda radimo <> (oznaka za razlicito)