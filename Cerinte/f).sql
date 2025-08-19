SELECT ID_joc, Tip_joc, Nr_partide, Data_inceput_joc, Data_sfarsit_joc, 
TIMESTAMPDIFF(HOUR, Data_inceput_joc, Data_sfarsit_joc) AS Timp FROM Joc 
WHERE Data_inceput_joc < "2025-04-01" AND Data_inceput_joc > "2025-01-01" 
AND Data_sfarsit_joc < "2025-04-01" AND Data_sfarsit_joc > "2025-01-01"
ORDER BY Tip_joc, Data_inceput_joc ASC