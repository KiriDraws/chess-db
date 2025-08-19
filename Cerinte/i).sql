SELECT t1.Nume, t2.ID_joc, t2.Tip_joc, t2.Data_inceput_joc, t2.Data_sfarsit_joc,
IF(t1.ID_Jucator = t2.Invingator, "Da", "Nu") AS Castigator
FROM Jucator AS t1, Joc AS t2
WHERE t1.ID_jucator = t2.Jucator1 OR t1.ID_jucator = t2.Jucator2 ORDER BY t1.Nume
