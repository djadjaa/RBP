/*
ne postoji sk godina tako da taj kurs nije odrzan -> kurs je odrzan u svakoj sk godini

izjednacicemo id predmeta i kursa

radicemo negaciju od non exists da bismo ispisali sve kurseve koji su odrzani u datim sk godinama
*/

select *
from da.predmet as p
where not exists (select *
                from da.skgodina sg
                where not exists (select *
                                from da.kurs k
                                where k.idpredmeta = p.id
                                and sg.skgodina = k.skgodina
                )
);