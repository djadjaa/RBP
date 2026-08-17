create function studenti(polarg char)
returns varchar(4000)
return
    case
        --u slucaju da nam je argument m ili z
        when lower(polarg) in ('z','m')
        then
            --tada sva imena spajamo u jedan red, sortirani rastuce
            (select listagg(distinct ime, ',') within group(order by ime asc)
             from da.dosije
             where lower(polarg)=pol)
        else
            'Pol ne moze biti ' || polarg
    end;

values studenti('m');
values studenti('x')