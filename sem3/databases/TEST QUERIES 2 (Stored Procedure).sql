CREATE OR ALTER PROCEDURE AddToAccounts @email NVARCHAR(50), @user NVARCHAR(50)
AS
	INSERT INTO dbo.Accounts
	VALUES (@email, @user)
GO

EXECUTE AddToAccounts @email = 'budasurazvan.mf@gmail.com', @user = 'taichi.suzuki'

GO
CREATE OR ALTER VIEW PlaylistsWithMostSongs
AS
	SELECT Playlists.name
	FROM Playlists
	INNER JOIN
	(SELECT r1.PlaylistID, r1.SongCount
	FROM (	
		SELECT TOP 1 PlaylistSongs.playlistID, COUNT(PlaylistSongs.songID) 'SongCount'
		FROM dbo.PlaylistSongs
		GROUP BY PlaylistSongs.playlistID
		ORDER BY COUNT(PlaylistSongs.songID) DESC
		) AS r1
		--WHERE SongCount = ( SELECT MAX(r1.SongCount) FROM r1)
	) AS r1
	ON Playlists.playlistId = r1.playlistID
GO


