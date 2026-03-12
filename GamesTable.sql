USE world;

START TRANSACTION;

CREATE TABLE Games (
    GameID CHAR(3) PRIMARY KEY,
    Title VARCHAR(50) NOT NULL,
    Genre VARCHAR(20) NOT NULL,
    ReleaseYear YEAR NOT NULL,
    Developer VARCHAR(50) NOT NULL,
    Code CHAR(3) NOT NULL,
    Price DECIMAL(6, 2)
);

INSERT INTO Games (GameID, Title, Genre, ReleaseYear, Developer, Code, Price) VALUES
('A23', 'Elden Ring', 'RPG', 2022, 'FromSoftware Inc.', 'USA', '59.99'),
('B52', 'Modern Warfare 2', 'FPS', 2009, 'InfinityWard', 'USA', '19.99'),
('C56', 'Sekiro', 'RPG', 2019, 'FromSoftware Inc.', 'JPN', '59.99'),
('D78', 'Valorant', 'FPS', 2020, 'RiotGames', 'USA', '0.00'),
('E65', 'League of Legends', 'MOBA', 2009, 'RiotGames', 'USA', '0.00'),
('F02', 'Batman: Arkham Knight', 'RPG', 2015, 'Rocksteady Studios', 'GBR', '19.99'),
('G45', 'Monster Hunter: World', 'RPG', 2018, 'Capcom', 'JPN', '29.99'),
('H63', 'Marvel\'s Spider-man', 'RPG', 2018, 'Insomniac Games', 'USA', '59.99'),
('I52', 'Counter Strike 2', 'FPS', 2023, 'Valve', 'USA', '0.00'),
('J58', 'Overwatch 2', 'FPS', 2022, 'Blizzard Entertainment', 'USA', '0.00'),
('K67', 'Tekken 8', 'Fighting', 2024, 'Bandai Namco Studios', 'JPN', '69.99');

COMMIT;
