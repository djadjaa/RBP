--kopija:
create table ispit1 as(
    select *
    from da.ispit
) with data;

update ispit1
set ocena = 10, DATPOLAGANJA = (
    select max(DATPOLAGANJA) from da.ISPIT --datum poslednjeg polozenog ispita
    )
where status not in ('p','n')
and OZNAKAROKA like 'jan2' and SKGODINA = 2016