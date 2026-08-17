--prosecna ocena, br onih koji su polozili, procenat polozenih cemo pod posebnom tabelom
with polozeni as (
    --navodimo ono sto bismo ispisali na izlaz da bismo grupisali po svemu ovome
    select ir.NAZIV nazivroka, p.NAZIV nazivpredmeta,p.ESPB brespb,
      avg(case when i.ocena>5 and i.STATUS='o' then i.OCENA*1.0 else null end) prosek,
           count(case when i.ocena>5 and i.STATUS='o' then 1 else 0 end) polozili,
           COUNT(CASE WHEN OCENA>5 AND STATUS='o' THEN 1 ELSE NULL END)*100.0/COUNT(*) procenatpolozenih
    from da.ispit i
    join da.PREDMET p on p.ID= i.IDPREDMETA
    join da.dosije d on d.indeks = i.indeks
    join da.ISPITNIROK ir on i.SKGODINA = ir.SKGODINA and i.OZNAKAROKA = ir.OZNAKAROKA
    group by ir.NAZIV, p.NAZIV, p.ESPB
),
--о наjуспешниjем предмету према броjу студената коjи су положили таj предмет у односу
--на броj приjављених испита из тог предмета у том испитном року.
najuspesniji as (
    select max(procenatpolozenih) maksimalniprocenat, nazivroka
    from polozeni
    group by nazivroka
    )
select nazivroka, nazivpredmeta, brespb, prosek, polozili, procenatpolozenih
from polozeni p
--specificno odvajamo podatke  za one ispite koji su najuspesnije prosli
where procenatpolozenih = (
    select maksimalniprocenat
    from najuspesniji n
    where n.nazivroka = p.nazivroka
    )
order by nazivroka desc;