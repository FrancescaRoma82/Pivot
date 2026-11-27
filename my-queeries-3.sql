SELECT 
    SUM(Ascolti) AS totale_ascolti_telefono
FROM '5-filtri.csv'
WHERE Dispositivo = 'Telefono';