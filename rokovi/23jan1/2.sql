with mesta as (
    --računamo prosečnu ocenu za svako mesto rođenja posebno
    --prvo podeli redove u grupe po mestu rođenja, zatim racuna prosek unutar svake grupe
    select d.mestorodjenja mr , coalesce(avg(i.ocena*1.0),5.0) prosek
    from da.dosije d join da.ispit i
        on d.INDEKS = i.INDEKS
        and DATDIPLOMIRANJA is not null
        and i.OCENA>5 and i.STATUS='o'
    group by MESTORODJENJA
)

select d.indeks, '<' || d.ime || '> <' || d.prezime || '>', d.MESTORODJENJA,
       decimal((avg(i.ocena*1.0) - prosek),5,2) "Razlika proseka studenta i proseka mesta"
from da.dosije d
join mesta m on d.MESTORODJENJA = m.mr
join da.ISPIT i on d.INDEKS = i.INDEKS
     and i.OCENA >5 and i.STATUS ='o'
--student studira vise od 4 godine
where 4 < (
    select count(distinct ug.SKGODINA)
    from da.UPISGODINE ug
    where ug.INDEKS = d.INDEKS
    )
--i nije jos uvek diplomirao
and d.DATDIPLOMIRANJA is null
group by d.indeks, d.ime, d.prezime, d.MESTORODJENJA, m.prosek
--pod kojim uslovom ih grupisemo
having avg(i.OCENA*1.0) > m.prosek
order by MESTORODJENJA asc, m.prosek desc;