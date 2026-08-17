/*
Prikazati trenutno vreme i trenutni datum u

    ISO formatu
    USA formatu
    EUR formatu.
*/

VALUES CHAR(CURRENT_DATE, ISO),
CHAR(CURRENT_DATE, USA),
CHAR(CURRENT_DATE, EUR),
CHAR(CURRENT_TIME, ISO),
CHAR(CURRENT_TIME, USA),
CHAR(CURRENT_TIME, EUR);