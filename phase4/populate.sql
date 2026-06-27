USE aot_db;

SET FOREIGN_KEY_CHECKS = 0;

INSERT INTO Wall_District (District_Name, Population, Direction, Wall_Name, Habitable) VALUES 
('Shiganshina', 0, 'South', 'Wall Maria', FALSE),
('Quint', 0, 'West', 'Wall Maria', FALSE),
('Trost', 52000, 'South', 'Wall Rose', TRUE),
('Karanes', 35000, 'East', 'Wall Rose', TRUE),
('Krolva', 30000, 'West', 'Wall Rose', TRUE),
('Utopia', 32000, 'North', 'Wall Rose', TRUE),
('Ragako', 0, 'South', 'Wall Rose', FALSE),
('Dauper', 1500, 'South', 'Wall Rose', TRUE),
('Yarckel', 2000, 'South', 'Wall Rose', TRUE),
('Stohess', 85000, 'East', 'Wall Sina', TRUE),
('Hermiha', 78000, 'South', 'Wall Sina', TRUE),
('Mitras', 200000, 'Center', 'Wall Sina', TRUE),
('Orvud', 65000, 'North', 'Wall Sina', TRUE);

INSERT INTO Expedition (ExpeditionID, Objective, Start_Date, End_Date) VALUES 
(56, 'Establish Supply Base', '849-06-05', '849-06-07'),
(57, 'Capture Female Titan', '850-07-14', '850-07-15'),
(58, 'Rescue Eren Yeager', '850-07-20', '850-07-21'),
(59, 'Retake Wall Maria', '850-09-30', '850-10-02'),
(100, 'Raid on Stohess', '850-07-18', '850-07-18'),
(101, 'Ocean Survey', '851-03-10', '851-04-20');


INSERT INTO Titan (TitanID, Height, Encounter_Location, First_Name, Last_Name, Type) VALUES 
(1, 60.00, 'Shiganshina', 'Bertolt', 'Hoover', 'Shifter'),
(2, 15.00, 'Shiganshina', 'Reiner', 'Braun', 'Shifter'),
(3, 14.00, 'Stohess', 'Annie', 'Leonhart', 'Shifter'),
(4, 15.00, 'Trost', 'Eren', 'Yeager', 'Shifter'),
(5, 17.00, 'Wall Rose', 'Zeke', 'Yeager', 'Shifter'),
(6, 5.00, 'Utgard Castle', 'Ymir', NULL, 'Shifter'),
(7, 15.00, 'Shiganshina', 'Dina', 'Fritz', 'Abnormal'), 
(8, 120.00, 'Orvud', 'Rod', 'Reiss', 'Abnormal'),
(9, 6.00, 'Forest of Giant Trees', NULL, NULL, 'Abnormal'), 
(10, 4.00, 'Trost', NULL, NULL, 'Pure'),
(11, 7.00, 'Trost', NULL, NULL, 'Pure'),
(12, 14.00, 'Trost', NULL, NULL, 'Pure'),
(13, 10.00, 'Ragako', 'Connie Mother', 'Springer', 'Pure'),
(14, 3.00, 'Utgard Castle', NULL, NULL, 'Pure'),
(15, 3.00, 'Dauper', NULL, NULL, 'Pure'),
(16, 10.00, 'Shiganshina', NULL, NULL, 'Pure');

INSERT INTO Titan_Shifters (TitanID, Titan_Name) VALUES 
(1, 'Colossal Titan'), 
(2, 'Armored Titan'), 
(3, 'Female Titan'),
(4, 'Attack Titan'), 
(5, 'Beast Titan'), 
(6, 'Jaw Titan');

INSERT INTO Abnormal_Titan (TitanID, Behaviour_Pattern) VALUES 
(7, 'Ignores humans to find specific target'),
(8, 'Attracted to large concentrations of people'),
(9, 'Displays reverence to subjects resembling Ymir');

INSERT INTO Pure_Titan (TitanID, Movement_Type) VALUES 
(10, 'Bipedal - Docile'), 
(11, 'Bipedal - Active'),
(12, 'Jumper'), 
(13, 'Immobile'),
(14, 'Quadrupedal'), 
(15, 'Slow Walker'), 
(16, 'Bipedal - Aggressive');


INSERT INTO Soldier (SoldierID, First_Name, Last_Name, Regiment, Status, `Rank`, Stationed_District) VALUES 
(101, 'Erwin', 'Smith', 'Survey Corps', 'Alive', 'Commander', 'Stohess'),
(102, 'Levi', 'Ackerman', 'Survey Corps', 'Alive', 'Captain', 'Stohess'),
(103, 'Hange', 'Zoe', 'Survey Corps', 'Alive', 'Section Commander', 'Trost'),
(104, 'Eren', 'Yeager', 'Survey Corps', 'Alive', 'Private', 'Trost'),
(105, 'Mikasa', 'Ackerman', 'Survey Corps', 'Alive', 'Private', 'Trost'),
(106, 'Armin', 'Arlert', 'Survey Corps', 'Alive', 'Private', 'Trost'),
(107, 'Jean', 'Kirstein', 'Survey Corps', 'Alive', 'Private', 'Trost'),
(108, 'Sasha', 'Braus', 'Survey Corps', 'Alive', 'Private', 'Trost'),
(109, 'Connie', 'Springer', 'Survey Corps', 'Alive', 'Private', 'Trost'),
(140, 'Floch', 'Forster', 'Survey Corps', 'Alive', 'Recruit', 'Stohess'),
(120, 'Dot', 'Pyxis', 'Garrison', 'Alive', 'Commander', 'Trost'),
(130, 'Nile', 'Dok', 'Military Police', 'Alive', 'Commander', 'Stohess'),
(122, 'Rico', 'Brzenska', 'Garrison', 'Alive', 'Squad Leader', 'Trost'),
(131, 'Hitch', 'Dreyse', 'Military Police', 'Alive', 'Private', 'Stohess'),
(132, 'Marlo', 'Freudenberg', 'Military Police', 'Alive', 'Private', 'Stohess'),
(110, 'Miche', 'Zacharius', 'Survey Corps', 'Deceased', 'Section Commander', 'Stohess'),
(121, 'Hannes', NULL, 'Garrison', 'Deceased', 'Captain', 'Trost'),
(150, 'Marco', 'Bodt', 'Survey Corps', 'Deceased', 'Cadet', 'Trost'),
(153, 'Oluo', 'Bozado', 'Survey Corps', 'Deceased', 'Private', 'Karanes'),
(154, 'Petra', 'Ral', 'Survey Corps', 'Deceased', 'Private', 'Karanes'),
(151, 'Thomas', 'Wagner', 'Survey Corps', 'Deceased', 'Cadet', 'Trost'),
(152, 'Mina', 'Carolina', 'Survey Corps', 'Deceased', 'Cadet', 'Trost'),
(155, 'Eld', 'Jinn', 'Survey Corps', 'Deceased', 'Private', 'Karanes'), 
(156, 'Gunther', 'Schultz', 'Survey Corps', 'Deceased', 'Private', 'Karanes'),
(157, 'Nanaba', NULL, 'Survey Corps', 'Deceased', 'Squad Leader', 'Trost'),
(158, 'Gelgar', NULL, 'Survey Corps', 'Deceased', 'Soldier', 'Trost'),
(159, 'Moblit', 'Berner', 'Survey Corps', 'Deceased', 'Executive Officer', 'Trost');

INSERT INTO Casualty_Record (SoldierID, Date_of_Casualty, Description) VALUES 
(110, '850-07-20', 'Killed by Beast Titan.'),
(121, '850-07-21', 'Eaten by the Smiling Titan.'),
(150, '850-05-10', 'Bitten in half during the Battle of Trost (Gear Stolen).'),
(151, '850-05-10', 'Swallowed whole by an Abnormal Titan in Trost.'),
(152, '850-05-10', 'Decapitated by a Titan after wire failure.'),
(153, '850-07-15', 'Killed by Female Titan kick in Forest of Giant Trees.'),
(154, '850-07-15', 'Stomped by Female Titan against a tree.'),
(155, '850-07-15', 'Bitten in half by Female Titan.'),
(156, '850-07-15', 'Neck sliced by Female Titan in ambush.'),
(157, '850-07-20', 'Devoured by Titans at Utgard Castle.'),
(158, '850-07-20', 'Devoured by Titans at Utgard Castle due to lack of gas.'),
(159, '850-09-30', 'Pushed Hange into a well to save her from Colossal explosion.');

INSERT INTO Equipment (EquipmentID, Type, Item_Condition, Assigned_SID) VALUES 
(201, 'ODM Gear V3', 'Excellent', 102),
(202, 'ODM Gear V1', 'Damaged', 104), 
(203, 'Thunder Spear', 'New', 105), 
(204, 'Signal Flare Gun', 'Good', 101),
(205, 'Musket', 'Loaded', 131), 
(206, 'Musket', 'Clean', 132), 
(207, 'Cannon (Fixed)', 'Maintenance', 122),
(208, 'Bow and Arrow', 'Good', 108), 
(209, 'ODM Gear V2', 'Good', 109), 
(215, 'Research Goggles', 'Scratched', 103),
(216, 'Sketchbook', 'Worn', 159), 
(210, 'ODM Gear V1', 'Destroyed', 110),
(211, 'ODM Gear V1', 'Missing', 150), 
(213, 'ODM Gear V1', 'Bloody', 153), 
(214, 'ODM Gear V1', 'Crushed', 154),
-- Unassigned Equipment (Allowed now because Assigned_SID is nullable)
(300, 'Extra Blades', 'New', NULL),
(301, 'Gas Canister', 'Refilled', NULL);


INSERT INTO Shifter_Ability (TitanID, Ability) VALUES 
(1, 'Steam Emission'), (1, 'Nuke Transformation'),
(2, 'Armor Hardening'), (2, 'Consciousness Transfer'),
(3, 'Crystal Hardening'), (3, 'Scream Summoning'),
(4, 'Memory Inheritance'), (4, 'Attack Rage'),
(5, 'Spinal Fluid Control'), (5, 'Perfect Pitch Throws'),
(6, 'High Agility'), (6, 'Claws and Teeth');

INSERT INTO Sighting_Log (TitanID, Sighting_Location, Sighting_Date) VALUES 
(1, 'Shiganshina', '845-04-10'),
(1, 'Trost', '850-05-10'),
(1, 'Shiganshina', '850-09-30'),
(2, 'Shiganshina', '845-04-10'),
(2, 'Wall Rose', '850-07-20'),
(2, 'Shiganshina', '850-09-30'),
(3, 'Karanes', '850-07-14'),
(3, 'Forest of Giant Trees', '850-07-15'),
(3, 'Stohess', '850-07-18'),
(4, 'Trost', '850-05-10'),
(4, 'Forest of Giant Trees', '850-07-15'),
(4, 'Stohess', '850-07-18'),
(5, 'Wall Rose', '850-07-19'),
(5, 'Utgard Castle', '850-07-20'),
(6, 'Utgard Castle', '850-07-20'),
(7, 'Shiganshina', '845-04-10'),
(7, 'Shiganshina', '850-07-21'),
(8, 'Orvud', '850-08-15'), 
(9, 'Forest of Giant Trees', '849-06-06'), 
(10, 'Trost', '850-05-12'),
(11, 'Trost', '850-05-12'),
(12, 'Trost', '850-05-10'),
(13, 'Ragako', '850-07-19'),
(14, 'Utgard Castle', '850-07-20'),
(15, 'Dauper', '850-07-19');

INSERT INTO Participation (SoldierID, ExpeditionID) VALUES 
(101, 57), (102, 57), (104, 57), (153, 57), (154, 57), (108, 57), (109, 57),
(104, 100), (105, 100), (130, 100), (131, 100), (132, 100), (102, 100),
(101, 58), (104, 58), (105, 58), (120, 58), (121, 58), (122, 58), (108, 58),
(101, 59), (102, 59), (103, 59), (104, 59), (105, 59), (106, 59), (107, 59), (108, 59), (109, 59), (140, 59), (159, 59);

INSERT INTO Encounters (TitanId, ExpeditionID) VALUES 
(3, 57), (3, 100), 
(9, 56), 
(2, 58), (7, 58), (5, 58), (14, 58),
(1, 59), (2, 59), (5, 59), (16, 59);

INSERT INTO Kills (SoldierID, ExpeditionID, TitanID, EquipmentID) VALUES 
(104, 58, 7, 202), 
(102, 56, 9, 201), 
(103, 56, 10, 215),
(103, 56, 11, 215),
(105, 58, 14, 203),
(102, 59, 5, 201), 
(108, 58, 15, 208);

INSERT INTO Engages (Soldier_Id, Titan_Id, Expedition_Id, District_Name) VALUES 
(154, 3, 57, 'Karanes'),     
(121, 7, 58, 'Shiganshina'),
(131, 3, 100, 'Stohess'),   
(104, 2, 58, 'Shiganshina'),
(102, 3, 57, 'Karanes'),
(140, 5, 59, 'Shiganshina'),
(101, 5, 59, 'Shiganshina'),
(106, 1, 59, 'Shiganshina');

SET FOREIGN_KEY_CHECKS = 1;