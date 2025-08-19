CREATE TEMPORARY TABLE temp1
SELECT t1.Invingator, count(t1.Invingator) AS Scor FROM Joc AS t1, Jucator AS t2 
WHERE t1.Invingator = t2.ID_jucator AND TIMESTAMPDIFF(YEAR, t2.Data_nasterii, CURDATE()) <= '10'
GROUP BY Invingator ORDER BY Scor DESC LIMIT 1;

SELECT t2.Nume, t1.Scor, TIMESTAMPDIFF(YEAR, t2.Data_nasterii, CURDATE()) AS Varsta
FROM temp1 AS t1, Jucator AS t2 WHERE t1.Invingator = t2.ID_jucator;



CREATE TEMPORARY TABLE temp2
SELECT t1.Invingator, count(t1.Invingator) AS Scor FROM Joc AS t1, Jucator AS t2 
WHERE t1.Invingator = t2.ID_jucator AND TIMESTAMPDIFF(YEAR, t2.Data_nasterii, CURDATE()) > '10' AND TIMESTAMPDIFF(YEAR, t2.Data_nasterii, CURDATE()) <= '18'
GROUP BY Invingator ORDER BY Scor DESC LIMIT 1;

SELECT t2.Nume, t1.Scor, TIMESTAMPDIFF(YEAR, t2.Data_nasterii, CURDATE()) AS Varsta
FROM temp2 AS t1, Jucator AS t2 WHERE t1.Invingator = t2.ID_jucator;



CREATE TEMPORARY TABLE temp3
SELECT t1.Invingator, count(t1.Invingator) AS Scor FROM Joc AS t1, Jucator AS t2 
WHERE t1.Invingator = t2.ID_jucator AND TIMESTAMPDIFF(YEAR, t2.Data_nasterii, CURDATE()) > '18' AND TIMESTAMPDIFF(YEAR, t2.Data_nasterii, CURDATE()) <= '40'
GROUP BY Invingator ORDER BY Scor DESC LIMIT 1;

SELECT t2.Nume, t1.Scor, TIMESTAMPDIFF(YEAR, t2.Data_nasterii, CURDATE()) AS Varsta
FROM temp3 AS t1, Jucator AS t2 WHERE t1.Invingator = t2.ID_jucator;



CREATE TEMPORARY TABLE temp4
SELECT t1.Invingator, count(t1.Invingator) AS Scor FROM Joc AS t1, Jucator AS t2 
WHERE t1.Invingator = t2.ID_jucator AND TIMESTAMPDIFF(YEAR, t2.Data_nasterii, CURDATE()) > '40' AND TIMESTAMPDIFF(YEAR, t2.Data_nasterii, CURDATE()) <= '50'
GROUP BY Invingator ORDER BY Scor DESC LIMIT 1;

SELECT t2.Nume, t1.Scor, TIMESTAMPDIFF(YEAR, t2.Data_nasterii, CURDATE()) AS Varsta
FROM temp4 AS t1, Jucator AS t2 WHERE t1.Invingator = t2.ID_jucator;



CREATE TEMPORARY TABLE temp5
SELECT t1.Invingator, count(t1.Invingator) AS Scor FROM Joc AS t1, Jucator AS t2 
WHERE t1.Invingator = t2.ID_jucator AND TIMESTAMPDIFF(YEAR, t2.Data_nasterii, CURDATE()) > '50'
GROUP BY Invingator ORDER BY Scor DESC LIMIT 1;

SELECT t2.Nume, t1.Scor, TIMESTAMPDIFF(YEAR, t2.Data_nasterii, CURDATE()) AS Varsta
FROM temp5 AS t1, Jucator AS t2 WHERE t1.Invingator = t2.ID_jucator;