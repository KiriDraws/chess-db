CREATE TEMPORARY TABLE temp2
Select Player, Count(*) AS Total FROM
(SELECT Jucator1 AS Player FROM Joc UNION ALL 
SELECT Jucator2 AS Player From Joc) d
GROUP BY Player ORDER BY Total DESC LIMIT 1;

Select t1.Nume, t2.Total FROM Jucator AS t1, temp2 AS t2 WHERE t1.ID_jucator = t2.Player;