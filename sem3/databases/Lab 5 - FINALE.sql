CREATE OR ALTER PROCEDURE insertRandomData
@norows INT
AS
BEGIN
	DECLARE @index INT
	SET @index = 1
	WHILE @index < @norows
	BEGIN
		DECLARE @a1 INT
		SET @a1 = FLOOR(RAND()*(100-25+1)+25)
		INSERT INTO TableA VALUES(@a1, @index)
		DECLARE @b1 INT
		SET @b1 = FLOOR(RAND()*(100-25+1)+25)
		INSERT INTO TableB VALUES(@b1)
		SET @index = @index + 1
	END
END
GO

--exec insertRandomData 10000
--GO

CREATE OR ALTER PROCEDURE insertRandomData_FKs
@norows INT
AS
BEGIN
	DECLARE @index INT
	SET @index = 1
	WHILE @index < @norows
	BEGIN
		DECLARE @aid INT
		SET @aid = FLOOR(RAND()*(10000-1+1)+1)
		DECLARE @bid INT
		SET @bid = FLOOR(RAND()*(10000-1+1)+1)
		INSERT INTO TableC VALUES(@aid, @bid)
		SET @index = @index + 1
	END
END
GO

--exec insertRandomData_FKs 10000
--GO

--a
drop index if exists idx_a1 on TableA
drop index if exists idx_unq_a2 on TableA
--clustered index scan:
select aid
from TableA
where a1 < 100

--clustered index seek:
select aid
from TableA
where aid = 1

create index idx_a1 on TableA(a1)
--nonclustered index scan:
select aid
from TableA

--nonclustered index seek:
select aid
from TableA
where a2 = 75


create index idx_unq_a2 on TableA(a2)
--key lookup
select aid, a1, a2
from TableA
WHERE a2 = 500


--b
drop index idx_b1 on TableB
--before
select *
from TableB
where b1 = 100

create index idx_b1 on TableB(b1)
--after
select *
from TableB
where b1 = 100

--c
GO
CREATE OR ALTER VIEW joinerView
AS (
	SELECT TableA.aid AS 'A-Side Identity ID', TableC.aid AS 'C-Side Identity ID', 
	TableA.a2 AS 'Local-Side Unique Identifier', TableA.a1 AS 'Quantum'
	FROM TableA INNER JOIN TableC 
	ON TableA.aid = TableC.aid
)
GO

select * from joinerView
drop index if exists idx_aid_tc
create index idx_aid_tc ON TableC(aid)
select * from joinerView
