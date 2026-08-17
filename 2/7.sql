select *
from da.DOSIJE d join da.ISPIT i
    on d.DATDIPLOMIRANJA = i.DATPOLAGANJA
    join da.PREDMET p on i.IDPREDMETA = p.ID