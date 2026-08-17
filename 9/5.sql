--#SET TERMINATOR @

create trigger brisanje_studenta
    --sprecava brisanje studenta koji je diplomirao
    before  delete
    on da.DOSIJE
    referencing old as stari
    for each row
    --ako red ispunjava status 'diplomirao'
    when ( stari.idstatusa in (
            select id
            from da.studentskistatus
            where naziv = 'Diplomirao'
            ) )
    --ukoliko ga zakaci, izbaci gresku da se ne moze obrisati student
    begin atomic
        SIGNAL SQLSTATE '75000' ('Ne mozete obrisati studenta koji je diplomirao');
    end @

INSERT INTO DA.DOSIJE (INDEKS, IDPROGRAMA, IME, PREZIME, IDSTATUSA, DATUPISA)
VALUES (20220001, 103, 'Marko', 'Petrovic', -2, current date)@

DELETE FROM DA.DOSIJE
WHERE INDEKS=20220001@

DROP TRIGGER BRISANJE_STUDENTA@