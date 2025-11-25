UPDATE dbo.Styles
SET noOfUpgrades = noOfUpgrades + 20, xpPerUnlock = xpPerUnlock / 2
WHERE specialization = 'strength' AND xpPerUnlock >= 1000

UPDATE dbo.Styles
SET specialization = 'vanguard'
WHERE specialization = 'defense' OR name LIKE '%Yagami%'


UPDATE dbo.Organizations
SET parentOrganization = 'self'
WHERE parentOrganization IS NULL

UPDATE dbo.Organizations
SET noOfMembers = CASE
					WHEN noOfMembers BETWEEN 0 and 1000 THEN noOfMembers / 2
					WHEN noOfMembers > 1000 THEN noOfMembers * 2
				  END
WHERE noOfMembers IS NOT NULL


UPDATE dbo.Characters
SET balance = 0
WHERE location IN ('Kineicho', 'Sotenbori', 'Nagoya', 'Onomichi', 'Yokohama')

UPDATE dbo.Characters
SET organization = 'PLACEHOLDER'
WHERE organization IS NULL or organization = 'Matsugane Family'