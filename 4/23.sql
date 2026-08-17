select ir.NAZIV, coalesce(dayname(DATPOLAGANJA),'X')
from da.ISPITNIROK ir LEFT join da.ISPIT i --za svaki ispit ispitujemo (ukljucujuci one sa null vrdnoscu)
    on ir.OZNAKAROKA = i.OZNAKAROKA and ir.SKGODINA = i.SKGODINA
where i.SKGODINA between 2000 and 2020