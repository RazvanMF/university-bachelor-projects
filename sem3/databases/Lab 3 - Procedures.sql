--RESET PROCEDURES
DROP PROCEDURE IF EXISTS createTable;
DROP PROCEDURE IF EXISTS dropTable;
DROP PROCEDURE IF EXISTS addPrimaryKey;
DROP PROCEDURE IF EXISTS removePrimaryKey;
DROP PROCEDURE IF EXISTS makeIDNotNullable;
DROP PROCEDURE IF EXISTS addCandidateUniqueKey;
DROP PROCEDURE IF EXISTS removeCandidateUniqueKey;
DROP PROCEDURE IF EXISTS addForeignKeyToHighscoreHolder;
DROP PROCEDURE IF EXISTS removeForeignKeyToHighscoreHolder;
DROP PROCEDURE IF EXISTS addDefaultConstraint;
DROP PROCEDURE IF EXISTS removeDefaultConstraint;
DROP PROCEDURE IF EXISTS addColumn;
DROP PROCEDURE IF EXISTS removeColumn;
DROP PROCEDURE IF EXISTS modifyDurationColumn;
DROP PROCEDURE IF EXISTS revertDurationColumn;
GO

--CREATE PROCEDURES
CREATE PROCEDURE createTable @appendToVersion NVARCHAR(5)
AS
	CREATE TABLE [KaraokeSongs](
		songID INT NOT NULL,
		name NVARCHAR(50),
		duration INT,
		highscore INT,
		highscoreHolder NVARCHAR(50)
	);

	IF (@appendToVersion = 'true')
	BEGIN
		DECLARE @newVersion FLOAT;
		SET @newVersion = (SELECT TOP 1 DBVersion.[version] FROM [DBVersion] ORDER BY DBVersion.[version] DESC) + 0.01;
		INSERT INTO [DBVersion]
		VALUES (@newVersion, 'createTable');

		UPDATE [CurrentVersion]
		SET [CurrentVersion].version = @newVersion
	END
GO

CREATE PROCEDURE dropTable @appendToVersion NVARCHAR(5)
AS
	DROP TABLE [KaraokeSongs];

	IF (@appendToVersion = 'true')
	BEGIN
		DELETE FROM [DBVersion]
		WHERE [DBVersion].[execProcedure] IS NOT NULL

				UPDATE [CurrentVersion]
		SET [CurrentVersion].version = 1.00
	END
GO

CREATE PROCEDURE addPrimaryKey @appendToVersion NVARCHAR(5)
AS
	ALTER TABLE [KaraokeSongs]
	ADD CONSTRAINT PK_songID PRIMARY KEY(songID);

	IF (@appendToVersion = 'true')
	BEGIN
		DECLARE @newVersion FLOAT;
		SET @newVersion = (SELECT TOP 1 DBVersion.[version] FROM [DBVersion] ORDER BY DBVersion.[version] DESC) + 0.01;
		INSERT INTO [DBVersion]
		VALUES (@newVersion, 'addPrimaryKey');

		UPDATE [CurrentVersion]
		SET [CurrentVersion].version = @newVersion
	END
GO

CREATE PROCEDURE removePrimaryKey @appendToVersion NVARCHAR(5)
AS
	ALTER TABLE [KaraokeSongs]
	DROP CONSTRAINT PK_songID;

	IF (@appendToVersion = 'true')
	BEGIN
		DECLARE @newVersion FLOAT;
		SET @newVersion = (SELECT TOP 1 DBVersion.[version] FROM [DBVersion] ORDER BY DBVersion.[version] DESC) + 0.01;
		INSERT INTO [DBVersion]
		VALUES (@newVersion, 'removePrimaryKey');

		UPDATE [CurrentVersion]
		SET [CurrentVersion].version = @newVersion
	END
GO

CREATE PROCEDURE addCandidateUniqueKey @appendToVersion NVARCHAR(5)
AS
	ALTER TABLE [KaraokeSongs]
	ADD CONSTRAINT UNQ_name UNIQUE(name);

	IF (@appendToVersion = 'true')
	BEGIN
		DECLARE @newVersion FLOAT;
		SET @newVersion = (SELECT TOP 1 DBVersion.[version] FROM [DBVersion] ORDER BY DBVersion.[version] DESC) + 0.01;
		INSERT INTO [DBVersion]
		VALUES (@newVersion, 'addCandidateUniqueKey');

		UPDATE [CurrentVersion]
		SET [CurrentVersion].version = @newVersion
	END
GO

CREATE PROCEDURE removeCandidateUniqueKey @appendToVersion NVARCHAR(5)
AS
	ALTER TABLE [KaraokeSongs]
	DROP CONSTRAINT UNQ_name;

	IF (@appendToVersion = 'true')
	BEGIN
		DECLARE @newVersion FLOAT;
		SET @newVersion = (SELECT TOP 1 DBVersion.[version] FROM [DBVersion] ORDER BY DBVersion.[version] DESC) + 0.01;
		INSERT INTO [DBVersion]
		VALUES (@newVersion, 'removeCandidateUniqueKey');

		UPDATE [CurrentVersion]
		SET [CurrentVersion].version = @newVersion
	END
GO

CREATE PROCEDURE addForeignKeyToHighscoreHolder @appendToVersion NVARCHAR(5)
AS
	ALTER TABLE [KaraokeSongs]
	ADD CONSTRAINT FK_HighscoreHolder_CharacterName FOREIGN KEY(highscoreHolder) REFERENCES Characters(name);

	IF (@appendToVersion = 'true')
	BEGIN
		DECLARE @newVersion FLOAT;
		SET @newVersion = (SELECT TOP 1 DBVersion.[version] FROM [DBVersion] ORDER BY DBVersion.[version] DESC) + 0.01;
		INSERT INTO [DBVersion]
		VALUES (@newVersion, 'addForeignKeyToHighscoreHolder');

		UPDATE [CurrentVersion]
		SET [CurrentVersion].version = @newVersion
	END
GO

CREATE PROCEDURE removeForeignKeyToHighscoreHolder @appendToVersion NVARCHAR(5)
AS
	ALTER TABLE [KaraokeSongs]
	DROP CONSTRAINT FK_HighscoreHolder_CharacterName;

	IF (@appendToVersion = 'true')
	BEGIN
		DECLARE @newVersion FLOAT;
		SET @newVersion = (SELECT TOP 1 DBVersion.[version] FROM [DBVersion] ORDER BY DBVersion.[version] DESC) + 0.01;
		INSERT INTO [DBVersion]
		VALUES (@newVersion, 'removeForeignKeyToHighscoreHolder');

		UPDATE [CurrentVersion]
		SET [CurrentVersion].version = @newVersion
	END
GO

CREATE PROCEDURE addDefaultConstraint @appendToVersion NVARCHAR(5)
AS
	ALTER TABLE [KaraokeSongs]
	ADD CONSTRAINT DEF_highscore DEFAULT 0 FOR highscore;

	IF (@appendToVersion = 'true')
	BEGIN
		DECLARE @newVersion FLOAT;
		SET @newVersion = (SELECT TOP 1 DBVersion.[version] FROM [DBVersion] ORDER BY DBVersion.[version] DESC) + 0.01;
		INSERT INTO [DBVersion]
		VALUES (@newVersion, 'addDefaultConstraint');

		UPDATE [CurrentVersion]
		SET [CurrentVersion].version = @newVersion
	END
GO

CREATE PROCEDURE removeDefaultConstraint @appendToVersion NVARCHAR(5)
AS
	ALTER TABLE [KaraokeSongs]
	DROP CONSTRAINT DEF_highscore

	IF (@appendToVersion = 'true')
	BEGIN
		DECLARE @newVersion FLOAT;
		SET @newVersion = (SELECT TOP 1 DBVersion.[version] FROM [DBVersion] ORDER BY DBVersion.[version] DESC) + 0.01;
		INSERT INTO [DBVersion]
		VALUES (@newVersion, 'removeDefaultConstraint');

		UPDATE [CurrentVersion]
		SET [CurrentVersion].version = @newVersion
	END
GO

CREATE PROCEDURE addColumn @appendToVersion NVARCHAR(5)
AS
	ALTER TABLE [KaraokeSongs]
	ADD difficulty INT;

	IF (@appendToVersion = 'true')
	BEGIN
		DECLARE @newVersion FLOAT;
		SET @newVersion = (SELECT TOP 1 DBVersion.[version] FROM [DBVersion] ORDER BY DBVersion.[version] DESC) + 0.01;
		INSERT INTO [DBVersion]
		VALUES (@newVersion, 'addColumn');

		UPDATE [CurrentVersion]
		SET [CurrentVersion].version = @newVersion
	END
GO

CREATE PROCEDURE removeColumn @appendToVersion NVARCHAR(5)
AS
	ALTER TABLE [KaraokeSongs]
	DROP COLUMN difficulty;

	IF (@appendToVersion = 'true')
	BEGIN
		DECLARE @newVersion FLOAT;
		SET @newVersion = (SELECT TOP 1 DBVersion.[version] FROM [DBVersion] ORDER BY DBVersion.[version] DESC) + 0.01;
		INSERT INTO [DBVersion]
		VALUES (@newVersion, 'removeColumn');

		UPDATE [CurrentVersion]
		SET [CurrentVersion].version = @newVersion
	END
GO

CREATE PROCEDURE modifyDurationColumn @appendToVersion NVARCHAR(5)
AS
	ALTER TABLE [KaraokeSongs]
	ALTER COLUMN duration NVARCHAR(50);

	IF (@appendToVersion = 'true')
	BEGIN
		DECLARE @newVersion FLOAT;
		SET @newVersion = (SELECT TOP 1 DBVersion.[version] FROM [DBVersion] ORDER BY DBVersion.[version] DESC) + 0.01;
		INSERT INTO [DBVersion]
		VALUES (@newVersion, 'modifyDurationColumn');

		UPDATE [CurrentVersion]
		SET [CurrentVersion].version = @newVersion
	END
GO

CREATE PROCEDURE revertDurationColumn @appendToVersion NVARCHAR(5)
AS
	ALTER TABLE [KaraokeSongs]
	ALTER COLUMN duration INT;

	IF (@appendToVersion = 'true')
	BEGIN
		DECLARE @newVersion FLOAT;
		SET @newVersion = (SELECT TOP 1 DBVersion.[version] FROM [DBVersion] ORDER BY DBVersion.[version] DESC) + 0.01;
		INSERT INTO [DBVersion]
		VALUES (@newVersion, 'revertDurationColumn');

		UPDATE [CurrentVersion]
		SET [CurrentVersion].version = @newVersion
	END
GO



IF (EXISTS(SELECT TABLE_NAME FROM [YakuzaDBNew].INFORMATION_SCHEMA.TABLES WHERE TABLE_NAME = 'KaraokeSongs'))
BEGIN
	EXEC dropTable @appendToVersion='true'
END
EXEC createTable @appendToVersion='true'
EXEC addPrimaryKey @appendToVersion='true'
EXEC addCandidateUniqueKey @appendToVersion='true'
--EXEC addForeignKeyToHighscoreHolder @appendToVersion='true'
EXEC addDefaultConstraint @appendToVersion='true'
EXEC addColumn @appendToVersion='true'
EXEC modifyDurationColumn @appendToVersion='true'
--EXEC dropTable @appendToVersion='true'