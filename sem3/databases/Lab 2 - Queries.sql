--Can I Begin by saying that this was the MOST ass HW in a LONG time?
--UNIONS
SELECT Characters.name, Characters.location
FROM Characters
WHERE Characters.name LIKE '%m%'
UNION
SELECT VideoGames.name
FROM VideoGames, Character_VideoGame_RelTable, Characters
WHERE VideoGames.vgID = Character_VideoGame_RelTable.vgID AND
	Character_VideoGame_RelTable.charID = Characters.charID AND
	Characters.location = 'Kamurocho'  -- 1

SELECT Characters.name AS 'Characters and Organizations associated with the Tojo Clan'
FROM Characters
WHERE Characters.organization IN
	(SELECT Organizations.name FROM Organizations WHERE Organizations.parentOrganization = 'Tojo Clan' OR Organizations.name = 'Tojo Clan')
UNION
SELECT Organizations.name
FROM Organizations
WHERE Organizations.parentOrganization = 'Tojo Clan' OR Organizations.name = 'Tojo Clan'  -- 2


--INTERSECTIONS
SELECT Characters.style AS 'Used Styles'
FROM Characters
INTERSECT
SELECT Styles.name
FROM Styles  -- 3

SELECT Characters.organization AS 'Organizations present in the Judgment games'
FROM Characters
WHERE Characters.name IN ('Takayuki Yagami', 'Masaharu Kaito', 'Fumiya Sugiura', 'Kenta Kasai', 'Toru Higashi')
INTERSECT
SELECT Organizations.name
FROM Organizations  -- 4


-- DIFFERENCES
SELECT Organizations.name AS 'Organizations not present'
FROM Organizations
WHERE Organizations.name NOT IN ('PLACEHOLDER')
EXCEPT
SELECT Characters.organization
FROM Characters  -- 5

SELECT Styles.name AS 'Styles not used'
FROM Styles
WHERE Styles.name != 'PLACEHOLDER'
EXCEPT
SELECT Characters.style
FROM Characters  -- 6


-- JOINS
-- Shows all characters that have a defined location, an organization and a style
SELECT DISTINCT Characters.name AS 'Character', Styles.name AS 'Style', Locations.name AS 'Location', Organizations.name AS 'Organization'
FROM Characters
INNER JOIN Styles ON Styles.name = Characters.style
INNER JOIN Locations ON Locations.name = Characters.location
INNER JOIN Organizations ON Organizations.name = Characters.organization  -- 7

--Shows all existent venues, their locations and the minigames/features they have to offer
SELECT Venues.name AS 'Venue', Locations.name AS 'Location', Minigames.name AS 'Minigames'
FROM Venues
LEFT JOIN Venue_Location_RelTable ON Venues.venID = Venue_Location_RelTable.venID
LEFT JOIN Locations ON Locations.locID = Venue_Location_RelTable.locID
LEFT JOIN Venue_Minigame_RelTable ON Venues.venID = Venue_Minigame_RelTable.venID
LEFT JOIN Minigames ON Minigames.mgID = Venue_Minigame_RelTable.mgID -- 8

--Shows all appearances of a character in any game
SELECT Characters.name, VideoGames.name
FROM Characters
RIGHT JOIN Character_VideoGame_RelTable ON Characters.charID = Character_VideoGame_RelTable.charID
RIGHT JOIN VideoGames ON VideoGames.vgID = Character_VideoGame_RelTable.vgID  -- 9

--Shows all sidestories done by all the characters
SELECT Characters.name, Sidestories.name, Sidestories.description
FROM Characters
FULL JOIN Character_Sidestory_RelTable ON Characters.charID = Character_Sidestory_RelTable.charID
FULL JOIN Sidestories ON Sidestories.sdsID = Character_Sidestory_RelTable.sdsID  -- 10

-- IN W/ SUBQUERY
-- All characters that are located inside a small or medium town
SELECT TOP 5 Characters.name, Characters.location
FROM Characters
WHERE Characters.location IN (
	SELECT Locations.name
	FROM Locations
	WHERE Locations.estimatedSize IN ('small', 'medium')
	)  -- 11

--ALL Characters with a strength based style, inside the Tojo Clan
SELECT Characters.name, Characters.style, Characters.organization
FROM Characters
WHERE Characters.style IN (
	SELECT Styles.name
	FROM Styles
	WHERE Styles.specialization = 'strength' AND Characters.organization IN (
		SELECT Organizations.name
		FROM Organizations
		WHERE Organizations.name = 'Tojo Clan' OR Organizations.parentOrganization = 'Tojo Clan'
		)
	)  -- 12

-- EXISTS W/ SUBQUERY
-- All Characters that have done a sidestory
SELECT DISTINCT Characters.name
FROM Characters
WHERE EXISTS (
	SELECT *
	FROM Character_Sidestory_RelTable
	WHERE Character_Sidestory_RelTable.charID = Characters.charID
	)  -- 13

-- All Characters that appeared in a game that costs at least 60 euros
SELECT Characters.name
FROM Characters
WHERE EXISTS (
	SELECT *
	FROM Character_VideoGame_RelTable, VideoGames
	WHERE Character_VideoGame_RelTable.charID = Characters.charID AND Character_VideoGame_RelTable.vgID = VideoGames.vgID AND VideoGames.price >= 60
	)  -- 14

-- SUBQUERY IN FROM CLAUSE
-- Prints out all sidequests that have a larger-than-average money reward
SELECT TOP 5 Sidestories.name, Sidestories.description, Sidestories.moneyReward
FROM (SELECT AVG(Sidestories.moneyReward) as Value FROM Sidestories) AS MedianMoney, Sidestories
WHERE Sidestories.moneyReward >= MedianMoney.Value  -- 15

-- Prints out all characters that have at least 100000 yen
SELECT DISTINCT Characters.name
FROM (SELECT DISTINCT Characters.balance FROM Characters WHERE Characters.balance >= 100000) AS MinimumThreshold, Characters
WHERE Characters.balance >= MinimumThreshold.balance  -- 16

-- GROUP BY, HAVING, AGGREGATION
-- Prints out all styles that are used by more than 1 character
SELECT COUNT(Characters.charID) AS 'used counter', Characters.style
FROM Characters
GROUP BY Characters.style
HAVING COUNT(Characters.charID) > 1  -- 17
ORDER BY COUNT(Characters.charID) DESC

-- Prints out the number of sidestories each character has done, assuming they've done at least 1
SELECT COUNT(Character_Sidestory_RelTable.charID) AS 'substories done', Characters.name
FROM Character_Sidestory_RelTable, Characters
WHERE Character_Sidestory_RelTable.charID = Characters.charID
GROUP BY Characters.name  -- 18
ORDER BY COUNT(Character_Sidestory_RelTable.charID) ASC

-- Prints out characters appearing more than the average number of the appearences for all characters
SELECT COUNT(VideoGames.vgID) AS 'appearances', Characters.name
FROM VideoGames, Characters, Character_VideoGame_RelTable
WHERE Character_VideoGame_RelTable.charID = Characters.charID AND Character_VideoGame_RelTable.vgID = VideoGames.vgID
GROUP BY Characters.name
HAVING COUNT(VideoGames.vgID) >= (SELECT AVG (Appearances)
		FROM (SELECT COUNT(Character_VideoGame_RelTable.vgID) AS 'Appearances' 
		FROM Character_VideoGame_RelTable 
		GROUP BY Character_VideoGame_RelTable.vgID) AS ID)  -- 19
ORDER BY COUNT(VideoGames.vgID) DESC

-- Prints out the number of minigames a venue can offer, as long as there are at least 1 more than the minimum
SELECT COUNT(Minigames.mgID) as 'minigames to offer', Venues.name
FROM Venues, Minigames, Venue_Minigame_RelTable
WHERE Venues.venID = Venue_Minigame_RelTable.venID AND Venue_Minigame_RelTable.mgID = Minigames.mgID
GROUP BY Venues.name
HAVING COUNT(Minigames.mgID) > (SELECT MIN (Appearances)
		FROM (SELECT COUNT(Venue_Minigame_RelTable.mgID) AS 'Appearances' 
		FROM Venue_Minigame_RelTable
		GROUP BY Venue_Minigame_RelTable.mgID) AS ID)
ORDER BY COUNT(Minigames.mgID) DESC  -- 20

-- ANY, ALL, AGGREGATION, IN/NOT IN

-- Prints out the styles that have at most 20 upgrades
SELECT Styles.name
FROM Styles
WHERE Styles.styleID = ANY (SELECT Styles.styleID FROM Styles WHERE Styles.noOfUpgrades <= 20 AND Styles.name != 'PLACEHOLDER')  -- 21
SELECT Styles.name
FROM Styles
WHERE Styles.styleID IN (SELECT Styles.styleID FROM Styles WHERE Styles.noOfUpgrades <= 20 AND Styles.name != 'PLACEHOLDER')

-- Prints out the organizations that have at least 1000 members
SELECT Organizations.name
FROM Organizations
WHERE Organizations.orgID = ANY (SELECT Organizations.orgID FROM Organizations WHERE Organizations.noOfMembers >= 1000) -- 22
SELECT Organizations.name
FROM Organizations
WHERE Organizations.noOfMembers > (SELECT AVG(Organizations.noOfMembers) FROM Organizations)

-- Prints out anything if and only if all locations are medium-sized (should print nothing)
SELECT Locations.name
FROM Locations
WHERE Locations.locID = ALL (SELECT Locations.locID FROM Locations WHERE Locations.estimatedSize = 'medium')  -- 23
SELECT Locations.name
FROM Locations
WHERE Locations.locID NOT IN (SELECT Locations.locID FROM Locations)

-- Prints out anything if and only if all characters are inside Kamurocho (should print nothing)
SELECT Characters.name
FROM Characters
WHERE Characters.charID = ALL (SELECT Characters.charID FROM Characters WHERE Characters.location = 'Kamurocho')  -- 24
SELECT Characters.name
FROM Characters
WHERE Characters.balance = (SELECT AVG(Characters.balance) FROM Characters)
