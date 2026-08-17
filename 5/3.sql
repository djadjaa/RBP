-- select count(IDPREDMETA) as brpolozenih, sum(ESPB) "brespb"
-- from da.ISPIT i join da.PREDMET p on i.IDPREDMETA = p.ID
-- where i.INDEKS=20160025 and status='o' and ocena>5

select sum(case
        when ocena > 5 and STATUS='o' then 1
        else 0
    end) ukupan_broj_položenih_predmeta, sum(case
            when ocena > 5 and STATUS = 'o' then ESPB
            else 0
        end) položenih_espb_bodova
from da.ISPIT i join da.PREDMET p on i.IDPREDMETA = p.ID
where i.INDEKS=20160025
