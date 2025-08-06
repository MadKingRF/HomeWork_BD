-- Создание таблицы Genres
CREATE TABLE Genres (
    GenreID SERIAL PRIMARY KEY,
    GenreName VARCHAR(255) NOT NULL
);

-- Создание таблицы Artists
CREATE TABLE Artists (
    ArtistID SERIAL PRIMARY KEY,
    ArtistName VARCHAR(255) NOT NULL
);

-- Создание таблицы Albums
CREATE TABLE Albums (
    AlbumID SERIAL PRIMARY KEY,
    AlbumName VARCHAR(255) NOT NULL,
    ReleaseDate DATE NOT NULL
);

-- Создание таблицы Tracks
CREATE TABLE Tracks (
    TrackID SERIAL PRIMARY KEY,
    TrackName VARCHAR(255) NOT NULL,
    Duration INT NOT NULL, -- в секундах
    AlbumID INT NOT NULL,
    FOREIGN KEY (AlbumID) REFERENCES Albums(AlbumID)
);

-- Создание таблицы Compilations
CREATE TABLE Compilations (
    CompilationID SERIAL PRIMARY KEY,
    CompilationName VARCHAR(255) NOT NULL,
    ReleaseDate DATE NOT NULL
);

-- Создание связывающей таблицы Artist_Genres
CREATE TABLE Artist_Genres (
    ArtistID INT NOT NULL,
    GenreID INT NOT NULL,
    PRIMARY KEY (ArtistID, GenreID),
    FOREIGN KEY (ArtistID) REFERENCES Artists(ArtistID),
    FOREIGN KEY (GenreID) REFERENCES Genres(GenreID)
);

-- Создание связывающей таблицы Artist_Albums
CREATE TABLE Artist_Albums (
    ArtistID INT NOT NULL,
    AlbumID INT NOT NULL,
    PRIMARY KEY (ArtistID, AlbumID),
    FOREIGN KEY (ArtistID) REFERENCES Artists(ArtistID),
    FOREIGN KEY (AlbumID) REFERENCES Albums(AlbumID)
);

-- Создание связывающей таблицы Compilation_Tracks
CREATE TABLE Compilation_Tracks (
    CompilationID INT NOT NULL,
    TrackID INT NOT NULL,
    PRIMARY KEY (CompilationID, TrackID),
    FOREIGN KEY (CompilationID) REFERENCES Compilations(CompilationID),
    FOREIGN KEY (TrackID) REFERENCES Tracks(TrackID)
);