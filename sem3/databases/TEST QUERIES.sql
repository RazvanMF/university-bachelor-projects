CREATE TABLE Artists (
	artistID INT NOT NULL PRIMARY KEY identity(1,1),
	name NVARCHAR(50) UNIQUE,
	country NVARCHAR(50),
	date_of_birth DATE
);

CREATE TABLE Songs (
	songID INT NOT NULL PRIMARY KEY identity(1,1),
	name NVARCHAR(50),
	duration INT CHECK(duration BETWEEN 1 AND 19),
	release_date DATE,
	main_artist NVARCHAR(50),

	FOREIGN KEY (main_artist) REFERENCES Artists(name)
);

CREATE TABLE FeaturingArtists (
	songID INT NOT NULL,
	artistID INT NOT NULL,

	PRIMARY KEY(songID, artistID),
	FOREIGN KEY (songID) REFERENCES Songs(songID),
	FOREIGN KEY (artistID) REFERENCES Artists(artistID)
)

CREATE TABLE Accounts (
	accID INT PRIMARY KEY identity(1,1),
	email NVARCHAR(50),
	username NVARCHAR(50) UNIQUE
);

CREATE TABLE Playlists (
	playlistID INT NOT NULL PRIMARY KEY identity(1,1),
	creatorID INT,
	createdByArtist BIT,
	name NVARCHAR(50)
);

CREATE TABLE PlaylistSongs (
	songID INT NOT NULL,
	playlistID INT NOT NULL,

	PRIMARY KEY(songID, playlistID),
	FOREIGN KEY (songID) REFERENCES Songs(songID),
	FOREIGN KEY (playlistID) REFERENCES Playlists(playlistID)
)