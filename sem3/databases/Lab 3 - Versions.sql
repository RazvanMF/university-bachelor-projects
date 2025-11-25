DROP PROCEDURE IF EXISTS versionSwitcher

IF (NOT EXISTS(SELECT * FROM [YakuzaDBNew].INFORMATION_SCHEMA.TABLES WHERE TABLE_NAME = 'CurrentVersion'))
BEGIN
	CREATE TABLE [CurrentVersion](
		version FLOAT PRIMARY KEY
	)

	INSERT INTO [CurrentVersion]
	VALUES(1.00);
END

IF (NOT EXISTS(SELECT * FROM [YakuzaDBNew].INFORMATION_SCHEMA.TABLES WHERE TABLE_NAME = 'DBVersion'))
BEGIN
	CREATE TABLE [DBVersion](
		version FLOAT PRIMARY KEY,
		execProcedure NVARCHAR(50)
	);

	INSERT INTO [DBVersion]
	VALUES(1.00, NULL);
END

IF (NOT EXISTS(SELECT * FROM [YakuzaDBNew].INFORMATION_SCHEMA.TABLES WHERE TABLE_NAME = 'ProcedureCatalog'))
BEGIN
	CREATE TABLE [ProcedureCatalog](
		execProcedure NVARCHAR(50),
		--description NVARCHAR(256),
		revProcedure NVARCHAR(50)
	);

	INSERT INTO [ProcedureCatalog]
	VALUES
	('createTable', 'dropTable'), 
	('dropTable', 'createTable'),
	('addPrimaryKey', 'removePrimaryKey'),
	('removePrimaryKey', 'addPrimaryKey'),
	('addCandidateUniqueKey', 'removeCandidateUniqueKey'),
	('removeCandidateUniqueKey', 'addCandidateUniqueKey'),
	('addForeignKeyToHighscoreHolder', 'removeForeignKeyToHighscoreHolder'),
	('removeForeignKeyToHighscoreHolder', 'addForeignKeyToHighscoreHolder'),
	('addDefaultConstraint', 'removeDefaultConstraint'),
	('removeDefaultConstraint', 'addDefaultConstraint'),
	('addColumn', 'removeColumn'),
	('removeColumn', 'addColumn'),
	('modifyDurationColumn', 'revertDurationColumn'),
	('revertDurationColumn', 'modifyDurationColumn')
END

GO
CREATE PROCEDURE versionSwitcher @version FLOAT
AS
	DECLARE @currentVersion FLOAT
	SET @currentVersion = (SELECT TOP 1 [CurrentVersion].version FROM CurrentVersion)
	DECLARE @command NVARCHAR(50)
	DECLARE @rioreverso NVARCHAR(50)

	IF (@currentVersion > @version) --execute only rioreversos
	BEGIN
		WHILE (@currentVersion != @version)
		BEGIN
			SET @command = (SELECT [DBVersion].execProcedure FROM [DBVersion] WHERE [DBVersion].version = @currentVersion)
			SET @rioreverso = (SELECT [ProcedureCatalog].revProcedure FROM [ProcedureCatalog] WHERE [ProcedureCatalog].execProcedure = @command)
			PRINT @command
			PRINT @rioreverso
			SET @currentVersion = @currentVersion - 0.01
			EXEC @rioreverso @appendToVersion='false'
		END
	END


	IF (@currentVersion < @version) -- execute only commands
	BEGIN
		SET @currentVersion = @currentVersion + 0.01
		WHILE (@currentVersion != @version + 0.01)
		BEGIN
			SET @command = (SELECT [DBVersion].execProcedure FROM [DBVersion] WHERE [DBVersion].version = @currentVersion)
			PRINT @command

			SET @currentVersion = @currentVersion + 0.01
			EXEC @command @appendToVersion='false'

		END
	END

	UPDATE [CurrentVersion]
	SET [CurrentVersion].version = @version
GO

SELECT * FROM CurrentVersion
EXEC versionSwitcher @version = 2
SELECT * FROM CurrentVersion
SELECT * FROM KaraokeSongs