create table apsolvent(
    indeks integer not null primary key,
    poenadokraja integer,
    godinastudija integer,
    vremeunosa date default current_date
);

create function is_polozeno(student integer, predmet integer)
returns boolean
return
    --da li je polozio ispit
    student in (select i.INDEKS
                from da.ISPIT i
                where i.STATUS='o'
                  and i.OCENA>5
                and i.IDPREDMETA = predmet);

create table ispitkopija as (
    select *
    from da.ispit
) with data;

create trigger unos_ispita
    after insert
    on ispitkopija --moze ali i ne mora
    referencing new as n
    for each row
    begin atomic
        update apsolvent a
        set a.poenadokraja = a.poenadokraja - (select espb
                                               from da.PREDMET p
                                               where p.ID = n.IDPREDMETA)
        where a.indeks = n.INDEKS;
    end;

delete from apsolvent
where poenadokraja = 0;