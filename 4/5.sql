select indeks, idpredmeta, ocena
case
WHEN OCENA=10 THEN 'deset'
WHEN OCENA=9 THEN 'devet'
WHEN OCENA=8 THEN 'osam'
WHEN OCENA=7 THEN 'sedam'
WHEN OCENA=6 THEN 'sest'
ELSE 'nepolozen'
end as OcenaSlovima
from da.ISPIT i
where status='o'