select count(distinct nullif(ocena,5))
from da.ISPIT

--ili count(distinct ocena) ... where ocena>5