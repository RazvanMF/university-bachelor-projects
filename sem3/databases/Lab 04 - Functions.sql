--IT'S FROM HELL, IT'S FROM HELL
CREATE OR ALTER PROCEDURE deleteData
@table_id INT
AS
 BEGIN
	DECLARE @table_name	NVARCHAR(50) = (SELECT [Name] FROM [Tables] WHERE TableId = @table_id)
	IF (EXISTS (SELECT * FROM INFORMATION_SCHEMA.COLUMNS WHERE  TABLE_NAME = @table_name AND COLUMN_NAME = 'name'))
	BEGIN
		DECLARE @delete_function NVARCHAR(MAX)
		SET @delete_function = 'DELETE FROM ' + @table_name + ' WHERE name LIKE ''%generic%''';
		PRINT @delete_function
		EXEC sp_executesql @delete_function
	END
	ELSE
	BEGIN
		DECLARE @full_delete_function NVARCHAR(MAX)
		SET @full_delete_function = 'DELETE FROM ' + @table_name;
		PRINT @full_delete_function
		EXEC sp_executesql @full_delete_function
		SET @full_delete_function = 'TRUNCATE TABLE' + @table_name;
		PRINT @full_delete_function
		EXEC sp_executesql @full_delete_function
	END
 END
GO

--GOD HELP US ALL, FOR ONLY HE CAN
CREATE OR ALTER PROCEDURE insertData
@table_id INT,
@nrOfRows INT
AS
 BEGIN
	--Get the table's name
	DECLARE @table_name	NVARCHAR(50) = (SELECT [Name] FROM [Tables] WHERE TableId = @table_id)

	--Need to insert NULL values, so we modify the last inserted record
	DECLARE @table_inserternull NVARCHAR(MAX) = 'INSERT INTO ' + QUOTENAME(@table_name) + ' DEFAULT VALUES';

	--Exec to modify last record
	DECLARE @table_updater NVARCHAR(MAX)

	--NU ATINGE. CRAPA
	--Gets the foreign keys specific to the table
	DECLARE @FK_Check TABLE(FK_Table NVARCHAR(50), FK NVARCHAR(100), FK_Column_Name NVARCHAR(50), PK_Table NVARCHAR(50))
	INSERT INTO @FK_Check
	SELECT 
		OBJECT_NAME(f.parent_object_id) AS [FK Table],
		f.name AS [Foreign Key],
		c.name AS foreignColumnName,
		OBJECT_NAME(f.referenced_object_id) AS [PK Table]
	FROM sys.foreign_keys f
		inner join sys.foreign_key_columns fk on f.parent_object_id = fk.parent_object_id and f.referenced_object_id = fk.referenced_object_id
		inner join sys.tables as t on fk.parent_object_id = t.object_id
		inner join sys.columns as c on fk.parent_object_id = c.object_id and fk.parent_column_id = c.column_id
	WHERE f.parent_object_id = OBJECT_ID(QUOTENAME(@table_name))

	--Checks if we have only ONE PK (most likely the ID), and if it does, proceed
	DECLARE @Primary_Keys INT = (SELECT COUNT(*) FROM (SELECT COLUMN_NAME FROM INFORMATION_SCHEMA.KEY_COLUMN_USAGE
		WHERE OBJECTPROPERTY(OBJECT_ID(CONSTRAINT_SCHEMA + '.' + QUOTENAME(CONSTRAINT_NAME)), 'IsPrimaryKey') = 1
		AND TABLE_NAME = @table_name) AS newTable)
	IF (@Primary_Keys = 1)
	BEGIN
		--counter for generics
		DECLARE @counter INT = 0

		WHILE (@counter < @nrOfRows)
		BEGIN
			--to insert the null row to be modified
			EXEC sp_executesql @table_inserternull
			--cursor that gets columns of the current table we're testing on
			DECLARE inserter_cursor CURSOR FOR
			SELECT COLUMN_NAME, ORDINAL_POSITION, IS_NULLABLE, DATA_TYPE, CHARACTER_MAXIMUM_LENGTH FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_NAME = @table_name
			OPEN inserter_cursor

			--variables to insert
			DECLARE @col_name NVARCHAR(50), @ord_pos INT, @nullable NVARCHAR(50), @data_type NVARCHAR(50), @char_max_length INT
			FETCH NEXT FROM inserter_cursor INTO @col_name, @ord_pos, @nullable, @data_type, @char_max_length

			--ALMOST universal, still assumes the ID will be an integer PK, most likely IDENTITY, get it, ignore the rest, and move on
			DECLARE @id_name NVARCHAR(50) = @col_name
			FETCH NEXT FROM inserter_cursor INTO @col_name, @ord_pos, @nullable, @data_type, @char_max_length
			WHILE @@FETCH_STATUS = 0
			BEGIN
				--universal variable, if we have to insert an int or an nvarchar
				DECLARE @column_record sql_variant

				--check if current column is foreign key
				IF (EXISTS (SELECT * FROM @FK_Check WHERE FK_Column_Name = @col_name))
				BEGIN
					--get referenced table
					DECLARE @destination_table NVARCHAR(MAX) = (SELECT PK_Table FROM @FK_Check WHERE FK_Column_Name = @col_name)
					--get appropiate value
					DECLARE @local_executor NVARCHAR(MAX) = 'SELECT TOP 1 name FROM ' + QUOTENAME(@destination_table)

					--create secondary table to insert the result into (SCREW SQL OH MY GOD)
					DECLARE @query_result TABLE (result NVARCHAR(50))
					INSERT INTO @query_result
					EXEC (@local_executor)

					--get name from table and delete everything (SEE ABOVE)
					DECLARE @foreign_name NVARCHAR(MAX)
					SET @foreign_name = (SELECT * FROM @query_result)
					DELETE FROM @query_result

					--redundant and ALMOST UNIVERSAL, verifies if the foreign key
					IF (@data_type = 'nvarchar')
					BEGIN
						--modify table updater function
						SET @table_updater = 'UPDATE ' + QUOTENAME(@table_name) + ' SET ' + QUOTENAME(@col_name) + ' = ' + '''' + CAST(@foreign_name as nvarchar(MAX)) + '''' + ' WHERE ' + QUOTENAME(@id_name) + ' = (SELECT MAX(' + QUOTENAME(@id_name) + ') FROM ' + QUOTENAME(@table_name) + ')'
					END
				END
				--if NOT foreign key, fill w/ LOREM IPSUM DOLOR SIT AMET
				ELSE
				BEGIN
					IF (@data_type = 'nvarchar')
					BEGIN
						SET @column_record = 'generic' + CAST(@counter as nvarchar);
						SET @table_updater = 'UPDATE ' + QUOTENAME(@table_name) + ' SET ' + QUOTENAME(@col_name) + ' = ' + '''' + CAST(@column_record as nvarchar(MAX)) + '''' + ' WHERE ' + QUOTENAME(@id_name) + ' = (SELECT MAX(' + QUOTENAME(@id_name) + ') FROM ' + QUOTENAME(@table_name) + ')'
					END

					IF (@data_type = 'int')
					BEGIN
						SET @column_record = 0;
						SET @table_updater = 'UPDATE ' + QUOTENAME(@table_name) + ' SET ' + QUOTENAME(@col_name) + ' = ' + CAST(@column_record as nvarchar(MAX)) + ' WHERE ' + QUOTENAME(@id_name) + ' = (SELECT MAX(' + QUOTENAME(@id_name) + ') FROM ' + QUOTENAME(@table_name) + ')'
					END
				END
				PRINT @table_updater
				EXEC sp_executesql @table_updater
		
				FETCH NEXT FROM inserter_cursor INTO @col_name, @ord_pos, @nullable, @data_type, @char_max_length
			END
			CLOSE inserter_cursor
			DEALLOCATE inserter_cursor
			SET @counter = @counter + 1
		END
	END
	--2 primary keys, so we need an extra case
	ELSE IF (@Primary_Keys = 2)
	BEGIN
		DECLARE @tally INT = 0
		WHILE (@tally < @nrOfRows)
		BEGIN
			DECLARE column_getter CURSOR FOR
			SELECT COLUMN_NAME, ORDINAL_POSITION, IS_NULLABLE, DATA_TYPE, CHARACTER_MAXIMUM_LENGTH FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_NAME = @table_name
			OPEN column_getter

			DECLARE @PKName1 NVARCHAR(MAX)
			DECLARE @PKName2 NVARCHAR(MAX)

			DECLARE @name_column NVARCHAR(MAX), @pos INT, @nully NVARCHAR(MAX), @type_of_data NVARCHAR(MAX), @char_len NVARCHAR(MAX)
			FETCH NEXT FROM column_getter INTO @name_column, @pos, @nully, @type_of_data, @char_len
			SET @PKName1 = @name_column
			FETCH NEXT FROM column_getter INTO @name_column, @pos, @nully, @type_of_data, @char_len
			SET @PKName2 = @name_column

			DECLARE @PK1 INT, @PK2 INT
			--EXISTS (SELECT * FROM @FK_Check WHERE FK_Column_Name = @PKName1) AND EXISTS (SELECT * FROM @FK_Check WHERE FK_Column_Name = @PKName2)
			IF (1 = 1)
				BEGIN
					--get referenced table
					DECLARE @dest_table1 NVARCHAR(MAX) = (SELECT PK_Table FROM @FK_Check WHERE FK_Column_Name = @PKName1)
					--PRINT @dest_table1
					DECLARE @dest_table2 NVARCHAR(MAX) = (SELECT PK_Table FROM @FK_Check WHERE FK_Column_Name = @PKName2)
					--PRINT @dest_table2
					--get appropiate value
					DECLARE @local_ex1 NVARCHAR(MAX) = 'SELECT TOP 1 ' + QUOTENAME(@PKName1) + ' FROM ' + QUOTENAME(@dest_table1) + 'ORDER BY NEWID()'
					DECLARE @local_ex2 NVARCHAR(MAX) = 'SELECT TOP 1 ' + QUOTENAME(@PKName2) + ' FROM ' + QUOTENAME(@dest_table2) + 'ORDER BY NEWID()'

					--create secondary table to insert the result into (SCREW SQL OH MY GOD)
					DECLARE @mid_result1 TABLE (result INT)
					INSERT INTO @mid_result1
					EXEC (@local_ex1)
					DECLARE @mid_result2 TABLE (result INT)
					INSERT INTO @mid_result2
					EXEC (@local_ex2)

					--get name from table and delete everything (SEE ABOVE)
					SET @PK1 = (SELECT * FROM @mid_result1)
					DELETE FROM @mid_result1
					SET @PK2 = (SELECT * FROM @mid_result2)
					DELETE FROM @mid_result2

					--PRINT @PK1
					--PRINT @PK2
				END

			DECLARE @special_inserter NVARCHAR(MAX) = 'INSERT INTO ' + QUOTENAME(@table_name) + ' VALUES (' + CAST(@PK1 AS NVARCHAR) + ', ' + CAST(@PK2 AS NVARCHAR) + ')'
			EXEC sp_executesql @special_inserter

			FETCH NEXT FROM column_getter INTO @name_column, @pos, @nully, @type_of_data, @char_len
			WHILE (@@FETCH_STATUS = 0)
			BEGIN
				--universal variable, if we have to insert an int or an nvarchar
				DECLARE @col_rec sql_variant

				--check if current column is foreign key
				IF (EXISTS (SELECT * FROM @FK_Check WHERE FK_Column_Name = @col_name))
				BEGIN
					--get referenced table
					DECLARE @dest_tablex NVARCHAR(MAX) = (SELECT PK_Table FROM @FK_Check WHERE FK_Column_Name = @col_name)
					--get appropiate value
					DECLARE @local_exx NVARCHAR(MAX) = 'SELECT TOP 1 name FROM ' + QUOTENAME(@destination_table)

					--create secondary table to insert the result into (SCREW SQL OH MY GOD)
					DECLARE @q_res TABLE (result NVARCHAR(50))
					INSERT INTO @q_res
					EXEC (@local_exx)

					--get name from table and delete everything (SEE ABOVE)
					DECLARE @foreign_val NVARCHAR(MAX)
					SET @foreign_val = (SELECT * FROM @q_res)
					DELETE FROM @q_res

					--redundant and ALMOST UNIVERSAL, verifies if the foreign key
					IF (@data_type = 'nvarchar')
					BEGIN
						--modify table updater function
						SET @table_updater = 'UPDATE ' + QUOTENAME(@table_name) + ' SET ' + QUOTENAME(@name_column) + ' = ' + '''' + CAST(@foreign_val as nvarchar(MAX)) + '''' + ' WHERE ' + QUOTENAME(@PKName1) + ' = ' + CAST(@PK1 as nvarchar) + ' AND ' + QUOTENAME(@PKName2) + ' = ' + CAST(@PK2 as nvarchar)
					END
				END
				--if NOT foreign key, fill w/ LOREM IPSUM DOLOR SIT AMET
				ELSE
				BEGIN
					IF (@data_type = 'nvarchar')
					BEGIN
						SET @col_rec = 'generic' + CAST(@tally as nvarchar);
						SET @table_updater = 'UPDATE ' + QUOTENAME(@table_name) + ' SET ' + QUOTENAME(@name_column) + ' = ' + '''' + CAST(@col_rec as nvarchar(MAX)) + '''' + ' WHERE ' + QUOTENAME(@PKName1) + ' = ' + CAST(@PK1 as nvarchar) + ' AND ' + QUOTENAME(@PKName2) + ' = ' + CAST(@PK2 as nvarchar)
					END

					IF (@data_type = 'int')
					BEGIN
						SET @col_rec = 0;
						SET @table_updater = 'UPDATE ' + QUOTENAME(@table_name) + ' SET ' + QUOTENAME(@name_column) + ' = ' + CAST(@col_rec as nvarchar(MAX)) + ' WHERE ' + QUOTENAME(@PKName1) + ' = ' + CAST(@PK1 as nvarchar) + ' AND ' + QUOTENAME(@PKName2) + ' = ' + CAST(@PK2 as nvarchar)
					END
				END
				PRINT @table_updater
				EXEC sp_executesql @table_updater
		
				FETCH NEXT FROM column_getter INTO @name_column, @pos, @nully, @type_of_data, @char_len
			END
			CLOSE column_getter
			DEALLOCATE column_getter
			SET @tally = @tally + 1
		END
	END

 END
GO

--NOT SO BAD, THIS PART AT LEAST
CREATE OR ALTER PROCEDURE selectData
@view_id INT
AS
	DECLARE @ViewName NVARCHAR(MAX) = (SELECT [Name] FROM [Views] WHERE ViewID = @view_id)
	DECLARE @executor NVARCHAR(MAX) = 'SELECT * FROM ' + QUOTENAME(@ViewName)
	PRINT @executor
	EXEC sp_executesql @executor
GO

--VIEWS CREATION

--TESTTABLES, TESTVIEWS ARE HARDCODED
CREATE OR ALTER VIEW VenuesAtLocationWithMinigames AS 
SELECT Venues.name AS 'Venue', Locations.name AS 'Location', Minigames.name AS 'Minigames'
FROM Venues
LEFT JOIN Venue_Location_RelTable ON Venues.venID = Venue_Location_RelTable.venID
LEFT JOIN Locations ON Locations.locID = Venue_Location_RelTable.locID
LEFT JOIN Venue_Minigame_RelTable ON Venues.venID = Venue_Minigame_RelTable.venID
LEFT JOIN Minigames ON Minigames.mgID = Venue_Minigame_RelTable.mgID
GO

CREATE OR ALTER VIEW CharactersAndTheirSubstories AS
SELECT COUNT(Character_Sidestory_RelTable.charID) AS 'substories done', Characters.name
FROM Character_Sidestory_RelTable, Characters
WHERE Character_Sidestory_RelTable.charID = Characters.charID
GROUP BY Characters.name
GO

CREATE OR ALTER VIEW BrokeCharacters AS 
SELECT Characters.name, Characters.balance
FROM Characters
WHERE Characters.balance < 10000
GO

