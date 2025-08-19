CREATE DEFINER=`testuser`@`localhost` PROCEDURE `d)add_game`(IN tip varchar(20), IN nume1 varchar(30), IN nume2 varchar(30), IN partide int)
BEGIN
	DECLARE id1 int;
    DECLARE id2 int;
    DECLARE new_id int;
	SET id1 := (SELECT ID_jucator FROM Jucator WHERE Nume = nume1);
    SET id2 := (SELECT ID_jucator FROM Jucator WHERE Nume = nume2);
    SET new_id := (SELECT MAX(ID_joc) FROM Joc) + 1;
    INSERT INTO Joc (ID_joc, Tip_joc, Jucator1, Jucator2, Nr_partide, Data_inceput_joc) VALUES (new_id, tip, id1, id2, partide, current_date());
END
