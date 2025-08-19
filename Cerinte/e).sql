CREATE DEFINER=`testuser`@`localhost` TRIGGER `Joc_AFTER_UPDATE` BEFORE UPDATE ON `Joc` FOR EACH ROW BEGIN
    IF NEW.Nr_partide_jucate = NEW.Nr_partide AND NEW.Scor_jucator_1 > NEW.Scor_jucator_2 THEN
		SET NEW.Invingator = NEW.Jucator1;
        SET NEW.Data_sfarsit_joc = current_date();
	ELSEIF NEW.Nr_partide_jucate = NEW.Nr_partide AND NEW.Scor_jucator_2 > NEW.Scor_jucator_1 THEN
		SET NEW.Invingator= NEW.Jucator2;
        SET NEW.Data_sfarsit_joc = current_date();
	END IF;
END
