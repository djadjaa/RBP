/*
Za sva imena studenata izdvojiti predmete na kojima su
studenti sa tim imenom dobili najveću ocenu.
Ukoliko su za neko ime studenti sa tim imenom iz više predmeta dobili maksimalnu ocenu,
izdvojiti sve takve predmete.
Izdvojiti ime, naziv predmeta i dobijenu ocenu.
Pored toga, izdvojiti takozvani dugi kod imena.
Dugi kod imena dobija se na sledeći način:

    -ukoliko je ocena koja je izdvojena uz ime nepoznata, dugi kod jeste niska 'NULL';
    -ukoliko je ocena koja je izdvojena uz ime manja od deset,
    dugi kod jeste niska koja se dobija prema
    forumli inicijale iz imena i naziva predmeta * ocena
    Npr. ako je Mirko položio Analizu 3 sa ocenom 6, kod je 'MAMAMAMAMAMA'.
    -ukoliko je dobijena ocena deset, kod predstavlja
    poslednje slovo imena ponovljeno 10 puta. Kolonu nazvati dugi kod.

Rezultat urediti prema imenu u opadajućem poretku.
*/

select IME, NAZIV, OCENA,
       case
           when ocena is null then 'NULL'
           when ocena < 10 then repeat(substring(ime,1,1) || substring(naziv,1,1), ocena)
           else repeat(substring(ime,1,1) || substring(naziv,1,1), 10)
       end dugikod
--uzimamo u obzir i null ocene, te radimo left join
from da.dosije d left join da.ispit i on d.INDEKS=i.INDEKS
    left join da.PREDMET p on p.id = i.IDPREDMETA
--podupit da je ispit polozen, poredjenje cija je ocena najveca
where not exists (select *
                  from da.ispit i1 join da.dosije d1
                  on i1.indeks = d1.indeks
                  where d1.ime = d.ime and i1.ocena>i.ocena and status='o')
order by ime desc;