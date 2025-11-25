CREATE OR ALTER PROCEDURE TableOperationTestSinglePK
AS
	SET NOCOUNT ON
	DECLARE @globalStartDate datetime = (SELECT GETDATE())
	DECLARE @globalEndDate datetime


	DECLARE @testID INT = (SELECT Tests.TestID FROM Tests WHERE Tests.name = 'TableOperationTestSinglePK')
	PRINT @testID

	DECLARE @globalTestRunID INT = 0
	IF (EXISTS (SELECT * FROM TestRuns))
	BEGIN
		SET @globalTestRunID = (SELECT MAX(TestRunID) FROM TestRuns) + 1
	END



	DECLARE @runTable TABLE(tbl_id INT, no_rows INT, position INT)
	INSERT INTO @runTable
	SELECT TableID, NoOfRows, Position FROM TestTables WHERE TestID = @testID
	SELECT * FROM @runTable

	--DELETION PROCESS
	DECLARE deleter CURSOR FOR
	SELECT * FROM @runTable
	ORDER BY Position ASC

	DECLARE @tbl INT, @rws INT, @pos INT

	OPEN deleter
	FETCH NEXT FROM deleter INTO @tbl, @rws, @pos
	WHILE (@@FETCH_STATUS = 0)
	BEGIN
		DECLARE @STARTTIMEDEL datetime = (SELECT GETDATE())
		EXEC deleteData @tbl
		DECLARE @ENDTIMEDEL datetime = (SELECT GETDATE())
		INSERT INTO TestRunTables VALUES
		(@globalTestRunID, @tbl, 'DELETE', @STARTTIMEDEL, @ENDTIMEDEL)
		FETCH NEXT FROM deleter INTO @tbl, @rws, @pos
	END
	CLOSE deleter
	DEALLOCATE deleter

	DECLARE inserter CURSOR FOR
	SELECT * FROM @runTable
	ORDER BY Position DESC

	--DECLARE @tbl INT, @rws INT, @pos INT
	OPEN inserter
	FETCH NEXT FROM inserter INTO @tbl, @rws, @pos
	WHILE (@@FETCH_STATUS = 0)
	BEGIN
		DECLARE @STARTTIMEINS datetime = (SELECT GETDATE())
		EXEC insertData @tbl, @rws
		DECLARE @ENDTIMEINS datetime = (SELECT GETDATE())
		INSERT INTO TestRunTables VALUES
		(@globalTestRunID, @tbl, 'INSERT', @STARTTIMEINS, @ENDTIMEINS)
		FETCH NEXT FROM inserter INTO @tbl, @rws, @pos
	END
	CLOSE inserter
	DEALLOCATE inserter

	DECLARE @desc NVARCHAR(MAX) = 'lorem ipsum dolor sit amet... on tables w/ only one PK'
	SET @globalEndDate = (SELECT GETDATE())

	INSERT INTO TestRuns VALUES
	(@desc, @globalStartDate, @globalEndDate)
GO

EXEC TableOperationTestSinglePK
go

CREATE OR ALTER PROCEDURE TableOperationTestMultiplePK
AS
	SET NOCOUNT ON
	DECLARE @globalStartDate datetime = (SELECT GETDATE())
	DECLARE @globalEndDate datetime

	DECLARE @testID INT = (SELECT Tests.TestID FROM Tests WHERE Tests.name = 'TableOperationTestMultiplePK')
	PRINT @testID

	DECLARE @globalTestRunID INT = 0
	IF (EXISTS (SELECT * FROM TestRuns))
	BEGIN
		SET @globalTestRunID = (SELECT MAX(TestRunID) FROM TestRuns) + 1
	END

	DECLARE @runTable TABLE(tbl_id INT, no_rows INT, position INT)
	INSERT INTO @runTable
	SELECT TableID, NoOfRows, Position FROM TestTables WHERE TestID = @testID
	SELECT * FROM @runTable

	--DELETION PROCESS
	DECLARE deleter CURSOR FOR
	SELECT * FROM @runTable
	ORDER BY Position ASC

	DECLARE @tbl INT, @rws INT, @pos INT

	OPEN deleter
	FETCH NEXT FROM deleter INTO @tbl, @rws, @pos
	WHILE (@@FETCH_STATUS = 0)
	BEGIN
		DECLARE @STARTTIMEDEL datetime = (SELECT GETDATE())
		EXEC deleteData @tbl
		DECLARE @ENDTIMEDEL datetime = (SELECT GETDATE())
		INSERT INTO TestRunTables VALUES
		(@globalTestRunID, @tbl, 'DELETE', @STARTTIMEDEL, @ENDTIMEDEL)
		FETCH NEXT FROM deleter INTO @tbl, @rws, @pos
	END
	CLOSE deleter
	DEALLOCATE deleter

	DECLARE inserter CURSOR FOR
	SELECT * FROM @runTable
	ORDER BY Position DESC

	--DECLARE @tbl INT, @rws INT, @pos INT
	OPEN inserter
	FETCH NEXT FROM inserter INTO @tbl, @rws, @pos
	WHILE (@@FETCH_STATUS = 0)
	BEGIN
		DECLARE @STARTTIMEINS datetime = (SELECT GETDATE())
		EXEC insertData @tbl, @rws
		DECLARE @ENDTIMEINS datetime = (SELECT GETDATE())
		INSERT INTO TestRunTables VALUES
		(@globalTestRunID, @tbl, 'INSERT', @STARTTIMEINS, @ENDTIMEINS)
		FETCH NEXT FROM inserter INTO @tbl, @rws, @pos
	END
	CLOSE inserter
	DEALLOCATE inserter

	DECLARE @desc NVARCHAR(MAX) = 'lorem ipsum dolor sit amet... on tables w/ multiple PKs'
	SET @globalEndDate = (SELECT GETDATE())

	INSERT INTO TestRuns VALUES
	(@desc, @globalStartDate, @globalEndDate)
GO

EXEC TableOperationTestMultiplePK
go

CREATE OR ALTER PROCEDURE ViewOperationTest
AS
	SET NOCOUNT ON
	DECLARE @globalStartDate datetime = (SELECT GETDATE())
	DECLARE @globalEndDate datetime

	DECLARE @testID INT = (SELECT Tests.TestID FROM Tests WHERE Tests.name = 'ViewOperationTest')

	DECLARE @globalTestRunID INT = 0
	IF (EXISTS (SELECT * FROM TestRuns))
	BEGIN
		SET @globalTestRunID = (SELECT MAX(TestRunID) FROM TestRuns) + 1
	END

	DECLARE @runView TABLE(view_id INT)
	INSERT INTO @runView
	SELECT ViewID FROM TestViews WHERE TestID = @testID
	SELECT * FROM @runView

	DECLARE executor CURSOR FOR
	SELECT * FROM @runView

	DECLARE @viewID INT
	OPEN executor
	FETCH NEXT FROM executor INTO @viewID
	WHILE (@@FETCH_STATUS = 0)
	BEGIN
		DECLARE @STARTTIMEINS datetime = (SELECT GETDATE())
		EXEC selectData @viewID
		DECLARE @ENDTIMEINS datetime = (SELECT GETDATE())
		INSERT INTO TestRunViews VALUES
		(@globalTestRunID, @viewID, @STARTTIMEINS, @ENDTIMEINS)
		FETCH NEXT FROM executor INTO @viewID
	END
	CLOSE executor
	DEALLOCATE executor

	DECLARE @desc NVARCHAR(MAX) = 'lorem ipsum dolor sit amet... on views'
	SET @globalEndDate = (SELECT GETDATE())

	INSERT INTO TestRuns VALUES
	(@desc, @globalStartDate, @globalEndDate)
GO

EXEC ViewOperationTest
go