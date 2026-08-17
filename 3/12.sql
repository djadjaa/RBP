select *
from da.predmet as p
where id = ANY(select idpredmeta
                from da.upisankurs uk);
                --ako bar jedna vrednost u sklopu ispunjava uslov, uslov sa ANY će biti zadovoljen.
--proveravamo da li je NEKI student upisao predmet