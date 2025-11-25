DELETE FROM dbo.Characters
WHERE organization IS NULL

DELETE FROM dbo.Characters
WHERE NOT location = 'Kamurocho'


DELETE FROM dbo.Organizations
WHERE noOfMembers <= 1000 and name != 'Keihin Gang'

DELETE FROM dbo.Organizations
WHERE name LIKE '%Family%'