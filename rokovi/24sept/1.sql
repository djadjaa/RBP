with numpolaganja as (
    select i.IDPREDMETA, count(distinct i.indeks) as numstud
    from da.ISPIT i
    group by i.IDPREDMETA
)
select p.id, p.naziv, u.NAZIV,
       (case
            when np.numstud <= 30 then 'I'
            when np.numstud between 30 and 50 then 'II'
            else 'III'
       end) as kategorija
from da.PREDMET p
join da.PREDMETPROGRAMA pp on p.ID = pp.IDPREDMETA
join da.STUDIJSKIPROGRAM sp on pp.IDPROGRAMA = sp.ID
                                    and sp.NAZIV='Informatika'
                                    and pp.VRSTA = 'Izborni'
--koji predmet uslovljava
left join da.USLOVNIPREDMET up on up.IDPREDMETA = p.ID
--uzimamo uslovni predmet
left join da.PREDMET u on u.ID = up.IDUSLOVNOGPREDMETA
left join numpolaganja np on np.IDPREDMETA = p.ID
order by p.NAZIV asc, u.NAZIV desc;