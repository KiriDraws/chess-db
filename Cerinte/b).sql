CREATE TABLE `project_DB`.`Jucator` (
  `ID_jucator` INT NOT NULL,
  `Nume` VARCHAR(30) NULL,
  `Data_nasterii` DATE NULL,
  `Data_inscrierii` DATE NULL,
  PRIMARY KEY (`ID_jucator`));
  
  ALTER TABLE Jucator ADD CHECK (Data_nasterii <= CURRENT_DATE());
  ALTER TABLE Jucator ADD CHECK (Data_inscrierii <= CURRENT_DATE());

CREATE TABLE `project_DB`.`Joc` (
  `ID_joc` INT NOT NULL,
  `Tip_joc` VARCHAR(20) NULL,
  `Jucator1` INT NULL,
  `Jucator2` INT NULL,
  `Nr_partide` INT(100) NULL,
  `Nr_partide_jucate` INT(100) NULL,
  `Scor_jucator_1` INT NULL,
  `Scor_jucator_2` INT NULL,
  `Data_inceput_joc` DATE NOT NULL,
  `Data_sfarsit_joc` DATE NULL,
  `Invingator` INT NULL,
  PRIMARY KEY (`ID_joc`));

ALTER TABLE Joc ADD CHECK (ID_Joc < 1000000000);
ALTER TABLE Joc ADD CHECK(Scor_jucator_1 <= Nr_partide_jucate);
ALTER TABLE Joc ADD CHECK(Scor_jucator_2 <= Nr_partide_jucate);
ALTER TABLE Joc ADD CHECK(Data_sfarsit_joc >= Data_inceput_joc || Data_sfarsit_joc is NULL);

ALTER TABLE Joc ADD FOREIGN KEY (Jucator1) REFERENCES Jucator(ID_jucator);
ALTER TABLE Joc ADD FOREIGN KEY (Jucator2) REFERENCES Jucator(ID_jucator);
ALTER TABLE Joc ADD FOREIGN KEY (Invingator) REFERENCES Jucator(ID_jucator);

