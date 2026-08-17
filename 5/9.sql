--Za svaki predmet izračunati koliko studenata ga je položilo. Izdvojite i predmete koje niko nije položio.

select p.NAZIV, count(indeks) kolkopolozilo
from da.PREDMET p left join da.ISPIT i on p.ID=i.IDPREDMETA --uzimamo u obzir nepolozene predmete
and ocena>5 and status='o' --ako stavimo where necemo uspeti ukljuciti ni one koje niko nije polozio
group by p.naziv, p.ID
