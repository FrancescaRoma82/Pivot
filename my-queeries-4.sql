SELECT 
Genere, 
SUM(Vendite) AS totale
   FROM read_csv('6-ordinamento.csv', decimal_separator = ',') 
GROUP BY Genere
ORDER BY totale DESC; 