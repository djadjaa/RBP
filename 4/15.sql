select *
from da.ISPIT
where current_date - 5 years - 8 months  < DATPOLAGANJA --baza je iz 2020 god i zato oduzimamo sa 5 god
/*

select *
from da.ISPIT
where current_date - DATPOLAGANJA < 50800 (prva cifra je br godina druge dve cifre br meseci poslednje dve cifre br dana)

*/