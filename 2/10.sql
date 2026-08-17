select p.IDPREDMETA, p.IDPROGRAMA, p.VRSTA, u.IDUSLOVNOGPREDMETA
from da.PREDMETPROGRAMA p left join da.USLOVNIPREDMET u /*radimo left join jer moze da nema uslovni predmet*/
    on p.IDPREDMETA = u.IDPREDMETA
