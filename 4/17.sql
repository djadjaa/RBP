select IME || ' ' || PREZIME, substr(ime,1,1) || '.' || substr(prezime,1,1) --mozemo i left(ime,1) umesto substr
    "Inicijali",
case 
    when MESTORODJENJA like 'Beograd%' then 'Bg'
    else MESTORODJENJA
end "Mesto rodjenja"
from da.DOSIJE