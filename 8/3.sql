CREATE VIEW ISPITNI_ROK_2018 AS
SELECT *
FROM DA.ISPITNIROK
WHERE SKGODINA>=2018;

--izlazi greska da vrednost koju pokusavamo da ubacimo ne postoji u roditeljskoj tabeli
--Da bi mogli da ubacimo ispitni rok 2022 potrebno je da prvo u tabelu skolskih godina
--ubacimo tu skolsku godinu (zbog restrikcija stranog ključa):

--INSERT INTO DA.SKOLSKAGODINA
--VALUES(2022, '1.10.2022', '30.9.2023');

--tada ce biti unet ispitni rok u tabelu nad kojom je pogled
--medjutim ako u pogledu unesemo rok iz 2015, bice unet u tabelu ali nece biti vidljiv u pogledu
INSERT INTO ISPITNI_ROK_2018
VALUES (2022, 'jan1', 'test2022', current date - 30 days, current date);

INSERT INTO DA.ISPITNIROK
VALUES (2022, 'jan2', 'test2022', current date - 30 days, current date);

INSERT INTO ISPITNI_ROK_2018
VALUES (2015, 'xxx', 'test2022', current date - 30 days, current date);

UPDATE ISPITNI_ROK_2018
SET OZNAKAROKA='test'
WHERE SKGODINA=2015 AND OZNAKAROKA='xxx';

DELETE FROM ISPITNI_ROK_2018
WHERE OZNAKAROKA='xxx'

DELETE FROM ISPITNI_ROK_2018
WHERE SKGODINA=2022