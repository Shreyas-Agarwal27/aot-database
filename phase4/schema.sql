DROP DATABASE IF EXISTS aot_db;
CREATE DATABASE aot_db;
USE aot_db;

CREATE TABLE Wall_District (
    District_Name VARCHAR(100) NOT NULL,
    Population INT DEFAULT 0,
    Direction VARCHAR(50),
    Wall_Name VARCHAR(50),
    Habitable BOOLEAN,
    PRIMARY KEY (District_Name),
    
    CONSTRAINT chk_pop_pos CHECK (Population >= 0),
    CONSTRAINT chk_wall_valid CHECK (Wall_Name IN ('Wall Maria', 'Wall Rose', 'Wall Sina')),
    CONSTRAINT chk_dir_valid CHECK (Direction IN ('North', 'South', 'East', 'West', 'Center'))
);

CREATE TABLE Expedition (
    ExpeditionID INT PRIMARY KEY,
    Objective TEXT,
    Start_Date DATE,
    End_Date DATE,
    Duration INT GENERATED ALWAYS AS (DATEDIFF(End_Date, Start_Date)) VIRTUAL,

    CONSTRAINT chk_dates CHECK (Start_Date <= End_Date)
);

CREATE TABLE Titan (
    TitanID INT PRIMARY KEY,
    Height DECIMAL(5,2),
    Encounter_Location VARCHAR(100),
    First_Name VARCHAR(100), 
    Last_Name VARCHAR(100),
    Type VARCHAR(50),
    
    CONSTRAINT chk_height CHECK (Height > 0),
    CONSTRAINT chk_type CHECK (Type IN ('Shifter', 'Abnormal', 'Pure'))
);

CREATE TABLE Soldier (
    SoldierID INT PRIMARY KEY,
    First_Name VARCHAR(100),
    Last_Name VARCHAR(100),
    Regiment VARCHAR(100),
    Status VARCHAR(50),
    `Rank` VARCHAR(50),
    
    Stationed_District VARCHAR(100), 

    CONSTRAINT chk_status CHECK (Status IN ('Alive', 'Deceased', 'MIA', 'Unknown', 'Retired')),
    FOREIGN KEY (Stationed_District) REFERENCES Wall_District(District_Name)
        ON UPDATE CASCADE
        ON DELETE SET NULL -- Reset to 0 if district is destroyed
);

CREATE TABLE Equipment (
    EquipmentID INT PRIMARY KEY,
    Type VARCHAR(100),
    Item_Condition VARCHAR(50), 
    Assigned_SID INT,
    
    UNIQUE (Assigned_SID), 
    FOREIGN KEY (Assigned_SID) REFERENCES Soldier(SoldierID)
        ON UPDATE CASCADE
        ON DELETE SET NULL -- Reset to 0 if soldier is deleted
);

CREATE TABLE Casualty_Record (
    SoldierID INT PRIMARY KEY,
    Date_of_Casualty DATE,
    Description TEXT,
    FOREIGN KEY (SoldierID) REFERENCES Soldier(SoldierID)
        ON UPDATE CASCADE
        ON DELETE CASCADE 
);

CREATE TABLE Pure_Titan (
    TitanID INT PRIMARY KEY,
    Movement_Type VARCHAR(100),
    FOREIGN KEY (TitanID) REFERENCES Titan(TitanID) 
        ON UPDATE CASCADE ON DELETE CASCADE
);

CREATE TABLE Abnormal_Titan (
    TitanID INT PRIMARY KEY,
    Behaviour_Pattern TEXT,
    FOREIGN KEY (TitanID) REFERENCES Titan(TitanID) 
        ON UPDATE CASCADE ON DELETE CASCADE
);

CREATE TABLE Titan_Shifters (
    TitanID INT PRIMARY KEY,
    Titan_Name VARCHAR(100),
    FOREIGN KEY (TitanID) REFERENCES Titan(TitanID) 
        ON UPDATE CASCADE ON DELETE CASCADE
);

CREATE TABLE Shifter_Ability (
    TitanID INT,
    Ability VARCHAR(100),
    PRIMARY KEY (TitanID, Ability),
    FOREIGN KEY (TitanID) REFERENCES Titan_Shifters(TitanID)
        ON UPDATE CASCADE ON DELETE CASCADE
);

CREATE TABLE Sighting_Log (
    TitanID INT NOT NULL,
    Sighting_Location VARCHAR(100),
    Sighting_Date DATE,
    PRIMARY KEY (TitanID, Sighting_Location, Sighting_Date),
    -- CONSTRAINT: "Every titan must have at least one entry" 
    -- (Enforced partially by checking FK existence here; STRICT enforcement requires triggers)
    FOREIGN KEY (TitanID) REFERENCES Titan(TitanID)
        ON UPDATE CASCADE ON DELETE CASCADE
);

CREATE TABLE Participation (
    SoldierID INT,
    ExpeditionID INT,
    PRIMARY KEY (SoldierID, ExpeditionID),
    FOREIGN KEY (SoldierID) REFERENCES Soldier(SoldierID)
        ON UPDATE CASCADE ON DELETE CASCADE,
    -- CONSTRAINT: "Expedition should come at least once"
    FOREIGN KEY (ExpeditionID) REFERENCES Expedition(ExpeditionID)
        ON UPDATE CASCADE ON DELETE CASCADE
);

CREATE TABLE Encounters (
    TitanId INT,
    ExpeditionID INT,
    PRIMARY KEY (TitanId, ExpeditionID),
    FOREIGN KEY (TitanId) REFERENCES Titan(TitanID)
        ON UPDATE CASCADE ON DELETE CASCADE,
    FOREIGN KEY (ExpeditionID) REFERENCES Expedition(ExpeditionID)
        ON UPDATE CASCADE ON DELETE CASCADE
);

CREATE TABLE Kills (
    SoldierID INT,
    ExpeditionID INT,
    TitanID INT,
    EquipmentID INT,
    PRIMARY KEY (SoldierID, ExpeditionID, TitanID),
    FOREIGN KEY (SoldierID) REFERENCES Soldier(SoldierID)
        ON UPDATE CASCADE ON DELETE CASCADE,
    FOREIGN KEY (ExpeditionID) REFERENCES Expedition(ExpeditionID)
        ON UPDATE CASCADE ON DELETE CASCADE,
    FOREIGN KEY (TitanID) REFERENCES Titan(TitanID)
        ON UPDATE CASCADE ON DELETE CASCADE,
    FOREIGN KEY (EquipmentID) REFERENCES Equipment(EquipmentID)
        ON UPDATE CASCADE ON DELETE CASCADE
);

CREATE TABLE Engages (
    Soldier_Id INT,
    Titan_Id INT,
    Expedition_Id INT,
    District_Name VARCHAR(100),
    PRIMARY KEY (Soldier_Id, Titan_Id, Expedition_Id, District_Name),
    FOREIGN KEY (Soldier_Id) REFERENCES Soldier(SoldierID)
        ON UPDATE CASCADE ON DELETE CASCADE,
    FOREIGN KEY (Titan_Id) REFERENCES Titan(TitanID)
        ON UPDATE CASCADE ON DELETE CASCADE,
    FOREIGN KEY (Expedition_Id) REFERENCES Expedition(ExpeditionID)
        ON UPDATE CASCADE ON DELETE CASCADE,
    FOREIGN KEY (District_Name) REFERENCES Wall_District(District_Name)
        ON UPDATE CASCADE ON DELETE CASCADE
);