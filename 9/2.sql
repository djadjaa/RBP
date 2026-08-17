create function studenti_sa_prosekom(x float)
returns varchar(4000) --vraća nisku sa indeksima studenata
return
    --pomocna tabela sa prosecima
    with proseci as (
        select indeks, decimal(avg(ocena+0.0),4,2) prosek
        from da.ispit
        where ocena>5 and status = 'o'
        group by indeks
    )
    --proveravamo da li je prosek isti kao argument funkcije
    --rezultate spajamo u 1 red
    select count(*) || ': ' || listagg(indeks,'-')
    from proseci
    where prosek = decimal(x,4,2);

VALUES (9.96, STUDENTI_SA_PROSEKOM(9.96)),
(10, STUDENTI_SA_PROSEKOM(10)),
(6, STUDENTI_SA_PROSEKOM(6));