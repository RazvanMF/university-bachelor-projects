--Resets (Truncate???)
DELETE FROM [Character_VideoGame_RelTable]
DELETE FROM [Venue_Location_RelTable]
DELETE FROM [Venue_Minigame_RelTable]
DELETE FROM [Character_Sidestory_RelTable]

DELETE FROM [Characters]
DBCC CHECKIDENT ('Characters', RESEED, 0)
GO

DELETE FROM [Organizations]
DBCC CHECKIDENT ('Organizations', RESEED, 0)
GO

DELETE FROM [Locations]
DBCC CHECKIDENT ('Locations', RESEED, 0)
GO

DELETE FROM [Styles]
DBCC CHECKIDENT ('Styles', RESEED, 0)
GO

DELETE FROM [VideoGames]
DBCC CHECKIDENT ('VideoGames', RESEED, 0)
GO

DELETE FROM [Venues]
DBCC CHECKIDENT ('Venues', RESEED, 0)
GO

DELETE FROM [Minigames]
DBCC CHECKIDENT ('Minigames', RESEED, 0)
GO

DELETE FROM [Sidestories]
DBCC CHECKIDENT ('Sidestories', RESEED, 0)
GO


--Styles
INSERT INTO dbo.Styles
	VALUES('PLACEHOLDER', 0, 'none', 0)
INSERT INTO dbo.Styles
	VALUES('Dragon of Dojima', 42, 'all-round', 2000)
INSERT INTO dbo.Styles
	VALUES('Mad Dog of Shimano', 21, 'speed', 1500)
INSERT INTO dbo.Styles
	VALUES('Saejima''s Tiger', 10, 'strength', 2000)
INSERT INTO dbo.Styles
	VALUES('Tanimura''s Tortoise', 12, 'defense', 1000)
INSERT INTO dbo.Styles
	VALUES('Akiyama''s Bird', 9, 'speed', 1000)
INSERT INTO dbo.Styles
	VALUES('Shinada''s Weapon Mastery', 32, 'all-round', 500)
INSERT INTO dbo.Styles
	VALUES('Yagami''s Crane', 24, 'speed', 1500)
INSERT INTO dbo.Styles
	VALUES('Yagami''s Tiger', 37, 'strength', 2000)
INSERT INTO dbo.Styles
	VALUES('Yagami''s Snake', 15, 'defense', 1500)
INSERT INTO dbo.Styles
	VALUES('Yagami''s Boxer', 29, 'all-round', 1000)
INSERT INTO dbo.Styles
	VALUES('Kaito''s Tank', 7, 'strength', 2500)
INSERT INTO dbo.Styles
	VALUES('Kaito''s Bruiser', 14, 'all-round', 2500)
INSERT INTO dbo.Styles
	VALUES('Brawler', 30, 'all-round', 750)
INSERT INTO dbo.Styles
	VALUES('Rush', 30, 'speed', 750)
INSERT INTO dbo.Styles
	VALUES('Beast', 30, 'strength', 750)
INSERT INTO dbo.Styles
	VALUES('Thug', 35, 'all-round', 1000)
INSERT INTO dbo.Styles
	VALUES('Breaker', 35, 'speed', 1000)
INSERT INTO dbo.Styles
	VALUES('Slugger', 35, 'strength', 1000)
INSERT INTO dbo.Styles
	VALUES('Kuze''s Enma Style', 1, 'strength', 1)
--INSERT INTO dbo.Styles
--	VALUES('Dragon of Dojima', 42, 'all-round', 2000) -- SHOULD VIOLATE REFERENTIAL INTEGRITY


--Locations
INSERT INTO dbo.Locations
	VALUES('PLACEHOLDER', 'medium')
INSERT INTO dbo.Locations
	VALUES('Kamurocho', 'medium')
INSERT INTO dbo.Locations
	VALUES('Sotenbori', 'medium')
INSERT INTO dbo.Locations
	VALUES('Yokohama', 'huge')
INSERT INTO dbo.Locations
	VALUES('Kineicho', 'small')
INSERT INTO dbo.Locations
	VALUES('Nagoya', 'large')
INSERT INTO dbo.Locations
	VALUES('Okinawa', 'small')
INSERT INTO dbo.Locations
	VALUES('Fukuoka', 'medium')
INSERT INTO dbo.Locations
	VALUES('Onomichi', 'large')
--INSERT INTO dbo.Locations
--VALUES('Onomichi', 'small') -- SHOULD VIOLATE REFERENTIAL INTEGRITY 


--Organizations
INSERT INTO dbo.Organizations
	VALUES('PLACEHOLDER', 0, NULL, NULL)
INSERT INTO dbo.Organizations
	VALUES('Tojo Clan', 32041, 'Daigo Dojima', NULL)
INSERT INTO dbo.Organizations
	VALUES('Omi Alliance', 49120, 'Tsubasa Kurosawa', NULL)
INSERT INTO dbo.Organizations
	VALUES('RK', 1761, 'Kazuki Soma', NULL)
INSERT INTO dbo.Organizations
	VALUES('Go-Ryu Clan', 2998, 'Ryuji Goda', 'Omi Alliance')
INSERT INTO dbo.Organizations
	VALUES('Ousaka Enterprises', 302, 'Naoki Katsuya', 'Omi Alliance')
INSERT INTO dbo.Organizations
	VALUES('Watase Family', 826, 'Masaru Watase', 'Omi Alliance')
INSERT INTO dbo.Organizations
	VALUES('Majima Family', 4324, 'Goro Majima', 'Tojo Clan')
INSERT INTO dbo.Organizations
	VALUES('Kanemura Enterprises', 562, 'Hiroaki Arai', 'Shibata Family')
INSERT INTO dbo.Organizations
	VALUES('Matsugane Family', 295, 'Mitsugu Matsugane', 'Tojo Clan')
INSERT INTO dbo.Organizations
	VALUES('Shibusawa Family', 1210, 'Keiji Shibusawa', 'Dojima Family')
INSERT INTO dbo.Organizations
	VALUES('Kenno Clan', 662, 'Daisaku Kuze', 'Dojima Family')
INSERT INTO dbo.Organizations
	VALUES('Taihei Association', 412, 'Hiroki Awano', 'Dojima Family')
INSERT INTO dbo.Organizations
	VALUES('Hakuho Clan', 979, 'Yoshitaka Mine', 'Tojo Clan')
INSERT INTO dbo.Organizations
	VALUES('Nishikiyama Family', 2314, 'Akira Nishikiyama', 'Tojo Clan')
INSERT INTO dbo.Organizations
	VALUES('Saejima Family', 1210, 'Taiga Saejima', 'Tojo Clan')
INSERT INTO dbo.Organizations
	VALUES('Keihin Gang', 412, 'Matsuhisa Koga', NULL)
--INSERT INTO dbo.Organizations
--	VALUES('Tojo Clan', 0, 'Kiryu Kazuma', NULL) -- SHOULD VIOLATE REFERENTIAL INTEGRITY


--Characters
INSERT INTO dbo.Characters
	VALUES ('Kiryu Kazuma', 41397, 'Dragon of Dojima', 'Onomichi', NULL)
INSERT INTO dbo.Characters
	VALUES ('Goro Majima', 327193, 'Mad Dog of Shimano', 'Kamurocho', 'Majima Family')
INSERT INTO dbo.Characters
	VALUES ('Takayuki Yagami', 69108, 'Yagami''s Tiger', 'Kamurocho', NULL)
INSERT INTO dbo.Characters
	VALUES ('Masaharu Kaito', 21998, 'Kaito''s Bruiser', 'Kamurocho', 'Matsugane Family')
INSERT INTO dbo.Characters
	VALUES ('Tatsuo Shinada', 217, 'Shinada''s Weapon Mastery', 'Nagoya', NULL)
INSERT INTO dbo.Characters
	VALUES ('Taiga Saejima', 10929, 'Saejima''s Tiger', 'Kineicho', 'Saejima Family')
INSERT INTO dbo.Characters
	VALUES ('Kenta Kasai', 8792, 'Kuze''s Enma Style', 'Kamurocho', 'Keihin Gang')
INSERT INTO dbo.Characters
	VALUES ('Daisaku Kuze', 142921, 'Kuze''s Enma Style', 'Kamurocho', 'Kenno Clan')
INSERT INTO dbo.Characters
	VALUES ('Toru Higashi', 59193, 'Brawler', 'Kamurocho', 'Matsugane Family')
INSERT INTO dbo.Characters
	VALUES ('Fumiya Sugiura', 77992, 'Rush', 'Yokohama', NULL)
--INSERT INTO dbo.Characters
--VALUES ('Kiryu Kazuma', 172349, 'Stock Style', 'Hiroshima', 'Tojo Clan') -- SHOULD VIOLATE REFERENTIAL INTEGRITY


--Video Games
INSERT INTO dbo.VideoGames
	VALUES('Yakuza', '2005-12-08', 30)
INSERT INTO dbo.VideoGames
	VALUES('Yakuza 2', '2006-12-07', 30)
INSERT INTO dbo.VideoGames
	VALUES('Yakuza 3', '2009-02-26', 20)
INSERT INTO dbo.VideoGames
	VALUES('Yakuza 4', '2010-03-18', 20)
INSERT INTO dbo.VideoGames
	VALUES('Yakuza 5', '2012-12-05', 20)
INSERT INTO dbo.VideoGames
	VALUES('Yakuza 0', '2015-03-12', 20)
INSERT INTO dbo.VideoGames
	VALUES('Yakuza 6: The Song of Life', '2016-12-08', 20)
INSERT INTO dbo.VideoGames
	VALUES('Yakuza: Like a Dragon', '2020-01-16', 60)
INSERT INTO dbo.VideoGames
	VALUES('Like a Dragon Gaiden: The Man Who Erased His Name', '2023-10-08', 40)
INSERT INTO dbo.VideoGames
	VALUES('Like a Dragon 8: Infinite Wealth', '2024-01-26', 70)
INSERT INTO dbo.VideoGames
	VALUES('Judgment', '2018-12-13', 40)
INSERT INTO dbo.VideoGames
	VALUES('Lost Judgment', '2021-09-14', 60)


--Venues
INSERT INTO dbo.Venues
VALUES('Karaokekan'), 
('Bacchus'),
('Smile Burger'),
('Yokohama 99'),
('Yagami Detective Agency'),
('Cabaret Grand'),
('Seiryo High School'),
('Ebisu Pawn'),
('Heaven''s Golf'),
('VR Paradise'),
('The Bee'),
('Girl''s Bite'),
('New Serena'),
('Underground Coliseum')


--Minigames
INSERT INTO dbo.Minigames
VALUES('Karaoke'),
('DiQ VR Game'),
('Darts'),
('Retro Gaming'),
('Golf'),
('Restaurant'),
('School Stories'),
('Bar'),
('Battles'),
('Shop'),
('Home'),
('Cabaret')

--Character-Videogame Relation Table
DECLARE @oneVgID INTEGER
DECLARE vgCursor
CURSOR FOR 
	SELECT vgID FROM VideoGames WHERE name LIKE '%Yakuza%' or name LIKE '%Like a Dragon%'

OPEN vgCursor
FETCH vgCursor INTO @oneVgID
WHILE(@@FETCH_STATUS = 0)
begin
	INSERT INTO Character_VideoGame_RelTable
	VALUES((SELECT charID FROM Characters WHERE name LIKE '%Kiryu%'), @oneVgID)
		INSERT INTO Character_VideoGame_RelTable
	VALUES((SELECT charID FROM Characters WHERE name LIKE '%Majima%'), @oneVgID)
	FETCH vgCursor INTO @oneVgID
	end
CLOSE vgCursor
DEALLOCATE vgCursor

DECLARE vgCursor
CURSOR FOR 
	SELECT vgID FROM VideoGames WHERE name LIKE '%Judgment%'

OPEN vgCursor
FETCH vgCursor INTO @oneVgID
WHILE(@@FETCH_STATUS = 0)
begin
	INSERT INTO Character_VideoGame_RelTable
		VALUES((SELECT charID FROM Characters WHERE name LIKE '%Yagami%'), @oneVgID)
	INSERT INTO Character_VideoGame_RelTable
		VALUES((SELECT charID FROM Characters WHERE name LIKE '%Kaito%'), @oneVgID)
	INSERT INTO Character_VideoGame_RelTable
		VALUES((SELECT charID FROM Characters WHERE name LIKE '%Sugiura%'), @oneVgID)
	INSERT INTO Character_VideoGame_RelTable
		VALUES((SELECT charID FROM Characters WHERE name LIKE '%Higashi%'), @oneVgID)
	INSERT INTO Character_VideoGame_RelTable
		VALUES((SELECT charID FROM Characters WHERE name LIKE '%Kasai%'), @oneVgID)
	FETCH vgCursor INTO @oneVgID
	end
CLOSE vgCursor
DEALLOCATE vgCursor

--FORTNITE

INSERT INTO Character_VideoGame_RelTable
	VALUES((SELECT charID FROM Characters WHERE name LIKE '%Kuze%'), (SELECT vgID FROM VideoGames WHERE name = 'Yakuza 0'))
INSERT INTO Character_VideoGame_RelTable
	VALUES((SELECT charID FROM Characters WHERE name LIKE '%Shinada%'), (SELECT vgID FROM VideoGames WHERE name = 'Yakuza 5'))
INSERT INTO Character_VideoGame_RelTable
	VALUES((SELECT charID FROM Characters WHERE name LIKE '%Saejima%'), (SELECT vgID FROM VideoGames WHERE name = 'Yakuza 4'))
INSERT INTO Character_VideoGame_RelTable
	VALUES((SELECT charID FROM Characters WHERE name LIKE '%Saejima%'), (SELECT vgID FROM VideoGames WHERE name = 'Yakuza 5'))
INSERT INTO Character_VideoGame_RelTable
	VALUES((SELECT charID FROM Characters WHERE name LIKE '%Saejima%'), (SELECT vgID FROM VideoGames WHERE name = 'Yakuza: Like a Dragon'))
INSERT INTO Character_VideoGame_RelTable
	VALUES((SELECT charID FROM Characters WHERE name LIKE '%Saejima%'), (SELECT vgID FROM VideoGames WHERE name = 'Like a Dragon 8: Infinite Wealth'))


-- Location-Venues Relation Table
DECLARE @oneLocID INTEGER
DECLARE locCursor
CURSOR FOR 
	SELECT LocID FROM Locations WHERE name NOT IN ('PLACEHOLDER')

OPEN locCursor
FETCH locCursor INTO @oneLocID
WHILE(@@FETCH_STATUS = 0)
begin
	INSERT INTO Venue_Location_RelTable
		VALUES((SELECT venID FROM Venues WHERE name LIKE '%Karaokekan%'), @oneLocID)
	INSERT INTO Venue_Location_RelTable
		VALUES((SELECT venID FROM Venues WHERE name LIKE '%Smile Burger%'), @oneLocID)
		INSERT INTO Venue_Location_RelTable
		VALUES((SELECT venID FROM Venues WHERE name LIKE '%Ebisu Pawn%'), @oneLocID)
	FETCH locCursor INTO @oneLocID
	end
CLOSE locCursor
DEALLOCATE locCursor

INSERT INTO Venue_Location_RelTable
	VALUES((SELECT venID FROM Venues WHERE name = 'Bacchus'), (SELECT locID FROM Locations WHERE name = 'Kamurocho'))
INSERT INTO Venue_Location_RelTable
	VALUES((SELECT venID FROM Venues WHERE name = 'Yokohama 99'), (SELECT locID FROM Locations WHERE name = 'Yokohama'))
INSERT INTO Venue_Location_RelTable
	VALUES((SELECT venID FROM Venues WHERE name LIKE '%Yagami%'), (SELECT locID FROM Locations WHERE name = 'Kamurocho'))
INSERT INTO Venue_Location_RelTable
	VALUES((SELECT venID FROM Venues WHERE name = 'Cabaret Grand'), (SELECT locID FROM Locations WHERE name = 'Sotenbori'))
INSERT INTO Venue_Location_RelTable
	VALUES((SELECT venID FROM Venues WHERE name = 'Seiryo High School'), (SELECT locID FROM Locations WHERE name = 'Yokohama'))
INSERT INTO Venue_Location_RelTable
	VALUES((SELECT venID FROM Venues WHERE name = 'Heaven''s Golf'), (SELECT locID FROM Locations WHERE name = 'Yokohama'))
INSERT INTO Venue_Location_RelTable
	VALUES((SELECT venID FROM Venues WHERE name = 'VR Paradise'), (SELECT locID FROM Locations WHERE name = 'Kamurocho'))
INSERT INTO Venue_Location_RelTable
	VALUES((SELECT venID FROM Venues WHERE name = 'VR Paradise'), (SELECT locID FROM Locations WHERE name = 'Yokohama'))
INSERT INTO Venue_Location_RelTable
	VALUES((SELECT venID FROM Venues WHERE name = 'The Bee'), (SELECT locID FROM Locations WHERE name = 'Yokohama'))
INSERT INTO Venue_Location_RelTable
	VALUES((SELECT venID FROM Venues WHERE name = 'Girl''s Bite'), (SELECT locID FROM Locations WHERE name = 'Yokohama'))
INSERT INTO Venue_Location_RelTable
	VALUES((SELECT venID FROM Venues WHERE name = 'New Serena'), (SELECT locID FROM Locations WHERE name = 'Kamurocho'))
INSERT INTO Venue_Location_RelTable
	VALUES((SELECT venID FROM Venues WHERE name LIKE '%Underground%'), (SELECT locID FROM Locations WHERE name = 'Kamurocho'))
INSERT INTO Venue_Location_RelTable
	VALUES((SELECT venID FROM Venues WHERE name LIKE '%Underground%'), (SELECT locID FROM Locations WHERE name = 'Sotenbori'))


-- Venues-Minigames Relation Table
INSERT INTO Venue_Minigame_RelTable
	VALUES((SELECT venID FROM Venues WHERE name = 'Karaokekan'), (SELECT mgID FROM Minigames WHERE name = 'Karaoke'))
INSERT INTO Venue_Minigame_RelTable
	VALUES((SELECT venID FROM Venues WHERE name = 'Bacchus'), (SELECT mgID FROM Minigames WHERE name = 'Restaurant'))
INSERT INTO Venue_Minigame_RelTable
	VALUES((SELECT venID FROM Venues WHERE name = 'Bacchus'), (SELECT mgID FROM Minigames WHERE name = 'Bar'))
INSERT INTO Venue_Minigame_RelTable
	VALUES((SELECT venID FROM Venues WHERE name = 'Bacchus'), (SELECT mgID FROM Minigames WHERE name = 'Darts'))
INSERT INTO Venue_Minigame_RelTable
	VALUES((SELECT venID FROM Venues WHERE name = 'Smile Burger'), (SELECT mgID FROM Minigames WHERE name = 'Restaurant'))
INSERT INTO Venue_Minigame_RelTable
	VALUES((SELECT venID FROM Venues WHERE name = 'Yokohama 99'), (SELECT mgID FROM Minigames WHERE name = 'Retro Gaming'))
INSERT INTO Venue_Minigame_RelTable
	VALUES((SELECT venID FROM Venues WHERE name = 'Yokohama 99'), (SELECT mgID FROM Minigames WHERE name = 'Home'))
INSERT INTO Venue_Minigame_RelTable
	VALUES((SELECT venID FROM Venues WHERE name = 'Yagami Detective Agency'), (SELECT mgID FROM Minigames WHERE name = 'Retro Gaming'))
INSERT INTO Venue_Minigame_RelTable
	VALUES((SELECT venID FROM Venues WHERE name = 'Yagami Detective Agency'), (SELECT mgID FROM Minigames WHERE name = 'Home'))
INSERT INTO Venue_Minigame_RelTable
	VALUES((SELECT venID FROM Venues WHERE name = 'Cabaret Grand'), (SELECT mgID FROM Minigames WHERE name = 'Bar'))
INSERT INTO Venue_Minigame_RelTable
	VALUES((SELECT venID FROM Venues WHERE name = 'Cabaret Grand'), (SELECT mgID FROM Minigames WHERE name = 'Cabaret'))
INSERT INTO Venue_Minigame_RelTable
	VALUES((SELECT venID FROM Venues WHERE name = 'Seiryo High School'), (SELECT mgID FROM Minigames WHERE name = 'School Stories'))
INSERT INTO Venue_Minigame_RelTable
	VALUES((SELECT venID FROM Venues WHERE name = 'Ebisu Pawn'), (SELECT mgID FROM Minigames WHERE name = 'Shop'))
INSERT INTO Venue_Minigame_RelTable
	VALUES((SELECT venID FROM Venues WHERE name = 'Heaven''s Golf'), (SELECT mgID FROM Minigames WHERE name = 'Golf'))
INSERT INTO Venue_Minigame_RelTable
	VALUES((SELECT venID FROM Venues WHERE name = 'VR Paradise'), (SELECT mgID FROM Minigames WHERE name LIKE '%DiQ%'))
INSERT INTO Venue_Minigame_RelTable
	VALUES((SELECT venID FROM Venues WHERE name = 'The Bee'), (SELECT mgID FROM Minigames WHERE name = 'Darts'))
INSERT INTO Venue_Minigame_RelTable
	VALUES((SELECT venID FROM Venues WHERE name = 'The Bee'), (SELECT mgID FROM Minigames WHERE name = 'Bar'))
INSERT INTO Venue_Minigame_RelTable
	VALUES((SELECT venID FROM Venues WHERE name = 'Girl''s Bite'), (SELECT mgID FROM Minigames WHERE name = 'Bar'))
INSERT INTO Venue_Minigame_RelTable
	VALUES((SELECT venID FROM Venues WHERE name = 'New Serena'), (SELECT mgID FROM Minigames WHERE name = 'Bar'))
INSERT INTO Venue_Minigame_RelTable
	VALUES((SELECT venID FROM Venues WHERE name = 'New Serena'), (SELECT mgID FROM Minigames WHERE name = 'Home'))
INSERT INTO Venue_Minigame_RelTable
	VALUES((SELECT venID FROM Venues WHERE name LIKE '%Underground%'), (SELECT mgID FROM Minigames WHERE name = 'Battles'))


-- Sidestories
INSERT INTO Sidestories
	VALUES('The Tax Lady', 'Kiryu is contacted on the telephone from someone from Marusa. The person turns out to be Agent Marui and the agent reveals that she needs assistance from Kiryu in investigating Maguro Enterprises.', 20000, 1000)
INSERT INTO Sidestories
	VALUES('Miracle on Tenkaichi Street', 'The characters Miracle Johnson and Stephen Spining are based on the real-life Michael Jackson and Steven Spielberg. Louis says that Spining directed the hit films "Indian Jeans," an allusion to Indiana Jones, and "A.T." an allusion to E.T.', 10000, 1500)
INSERT INTO Sidestories
	VALUES('Passport to Pizza', 'When Kiryu walks east in the Champion''s district he will stumble upon a girl that needs medicine, you can give her any health/heat potion.', 15000, 750)
INSERT INTO Sidestories
	VALUES('Big Squirrels Don''t Cry', 'In Fukutoku Park, Futaba tells Yagami that she has found another squirrel and asks if he wants to look at it with her. The picture, just like the first one outside of Seiryo High School, is of a squirrel listening carefully.', 0, 10000)
INSERT INTO Sidestories
	VALUES('Dueling Dojos', 'Through observation, Yagami follows the sounds Ryan in making and sees he is on the wall above the staircase. Ryan explains he opened a dojo, but his students were peached by a rival dojo founded by a ex-Spetsnaz Borscht Kalashnikov.', 100000, 5000)
INSERT INTO Sidestories
	VALUES('Secrets of Cats', 'Yagami has to find a very important cat.', 400000, 300)
INSERT INTO Sidestories
	VALUES('Revenge of the Keihin Gang', 'Yagami is given a 10-million yen request, but it''s a trap.', 600000, 1000)
INSERT INTO Sidestories
	VALUES('The Little Match Girl', 'Saejima buys matches from a match girl selling them in Tsukimino', 0, 3000)
INSERT INTO Sidestories
	VALUES('Brother and Sister', 'While walking through the Underground Mall, Taiga Saejima is pickpocketed by a child wearing a cap.', 0, 5000)
INSERT INTO Sidestories
	VALUES('A Final Request', 'Receiving an anonymous request at the Yagami Detective Agency, Yagami heads to Little Asia to meet his client. He approaches his client, a man in sunglasses. The man introduces himself as Shin Amon and makes his request clear: a duel.', 1000000, 300)


-- Character-Sidestory Relation Table
INSERT INTO Character_Sidestory_RelTable
	VALUES((SELECT charID FROM Characters WHERE name LIKE '%Kiryu%'), (SELECT sdsID FROM Sidestories WHERE name LIKE '%Tax%'))
INSERT INTO Character_Sidestory_RelTable
	VALUES((SELECT charID FROM Characters WHERE name LIKE '%Kiryu%'), (SELECT sdsID FROM Sidestories WHERE name LIKE '%Miracle%'))
INSERT INTO Character_Sidestory_RelTable
	VALUES((SELECT charID FROM Characters WHERE name LIKE '%Kiryu%'), (SELECT sdsID FROM Sidestories WHERE name LIKE '%Passport%'))
INSERT INTO Character_Sidestory_RelTable
	VALUES((SELECT charID FROM Characters WHERE name LIKE '%Kiryu%'), (SELECT sdsID FROM Sidestories WHERE name LIKE '%Final%'))
INSERT INTO Character_Sidestory_RelTable
	VALUES((SELECT charID FROM Characters WHERE name LIKE '%Majima%'), (SELECT sdsID FROM Sidestories WHERE name LIKE '%Tax%'))
INSERT INTO Character_Sidestory_RelTable
	VALUES((SELECT charID FROM Characters WHERE name LIKE '%Majima%'), (SELECT sdsID FROM Sidestories WHERE name LIKE '%Final%'))
INSERT INTO Character_Sidestory_RelTable
	VALUES((SELECT charID FROM Characters WHERE name LIKE '%Yagami%'), (SELECT sdsID FROM Sidestories WHERE name LIKE '%Squirrel%'))
INSERT INTO Character_Sidestory_RelTable
	VALUES((SELECT charID FROM Characters WHERE name LIKE '%Yagami%'), (SELECT sdsID FROM Sidestories WHERE name LIKE '%Dojo%'))
INSERT INTO Character_Sidestory_RelTable
	VALUES((SELECT charID FROM Characters WHERE name LIKE '%Yagami%'), (SELECT sdsID FROM Sidestories WHERE name LIKE '%Cats%'))
INSERT INTO Character_Sidestory_RelTable
	VALUES((SELECT charID FROM Characters WHERE name LIKE '%Yagami%'), (SELECT sdsID FROM Sidestories WHERE name LIKE '%Keihin%'))
INSERT INTO Character_Sidestory_RelTable
	VALUES((SELECT charID FROM Characters WHERE name LIKE '%Yagami%'), (SELECT sdsID FROM Sidestories WHERE name LIKE '%Final%'))
INSERT INTO Character_Sidestory_RelTable
	VALUES((SELECT charID FROM Characters WHERE name LIKE '%Kaito%'), (SELECT sdsID FROM Sidestories WHERE name LIKE '%Cats%'))
INSERT INTO Character_Sidestory_RelTable
	VALUES((SELECT charID FROM Characters WHERE name LIKE '%Kaito%'), (SELECT sdsID FROM Sidestories WHERE name LIKE '%Keihin%'))
INSERT INTO Character_Sidestory_RelTable
	VALUES((SELECT charID FROM Characters WHERE name LIKE '%Higashi%'), (SELECT sdsID FROM Sidestories WHERE name LIKE '%Keihin%'))
INSERT INTO Character_Sidestory_RelTable
	VALUES((SELECT charID FROM Characters WHERE name LIKE '%Sugiura%'), (SELECT sdsID FROM Sidestories WHERE name LIKE '%Keihin%'))
INSERT INTO Character_Sidestory_RelTable
	VALUES((SELECT charID FROM Characters WHERE name LIKE '%Saejima%'), (SELECT sdsID FROM Sidestories WHERE name LIKE '%Match%'))
INSERT INTO Character_Sidestory_RelTable
	VALUES((SELECT charID FROM Characters WHERE name LIKE '%Saejima%'), (SELECT sdsID FROM Sidestories WHERE name LIKE '%Brother%'))
INSERT INTO Character_Sidestory_RelTable
	VALUES((SELECT charID FROM Characters WHERE name LIKE '%Saejima%'), (SELECT sdsID FROM Sidestories WHERE name LIKE '%Final%'))