CREATE TEMPORARY TABLE temp1
SELECT Invingator, count(Invingator) AS Scor FROM Joc WHERE Tip_joc = "sah" GROUP BY Invingator ORDER BY Scor DESC LIMIT 1;

SELECT t1.Nume, t2.Scor FROM Jucator AS t1, temp1 AS t2 WHERE t1.ID_Jucator = t2.Invingator;
