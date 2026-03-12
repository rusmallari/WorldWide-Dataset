USE world;

START TRANSACTION;

CREATE TABLE asianmainexport (
    countryCode VARCHAR(3),
    product VARCHAR(50),
    prodValue decimal(14,2),
    prodYear INT
);

INSERT INTO asianmainexport (countryCode, product, prodValue, prodYear) 
VALUES ('AFG', 'Coal', 1030000000, 2022),
('IND', 'Petroleum', 86200000000, 2022),
('CHN', 'Transmitters', 272000000000, 2022),
('IDN', 'Coal', 50800000000, 2022),
('PAK', 'Rice', 2550000000, 2022),
('BGD', 'Shirts', 9060000000, 2022),
('JPN', 'Cars', 89000000000, 2022),
('PHL', 'Integrated Circuits', 32400000000, 2022),
('VNM', 'Transmitters', 58500000000, 2022),
('IRN', 'Petroleum', 585000000, 2022),
('TUR', 'Petroleum', 12300000000, 2022),
('THA', 'Office Machine Parts', 19300000000, 2022),
('MMR', 'Petroleum', 3490000000, 2022),
('KOR', 'Integrated Circuits', 121000000000, 2022),
('IRQ', 'Petroleum', 111000000000, 2023),
('SAU', 'Petroleum', 236000000000, 2022),
('UZB', 'Gold', 5180000000, 2022),
('YEM', 'Petroleum', 992000000, 2022),
('MYS', 'Integrated Circuits', 78900000000, 2022),
('NPL', 'Olive Oil', 184000000, 2022),
('PRK', 'Tungsten Ore', 30900000, 2022),
('SYR', 'Olive Oil', 140000000, 2022),
('LKA', 'Tea', 1290000000, 2022),
('KAZ', 'Petroleum', 47600000000, 2022),
('KHM', 'Knit Sweaters', 3090000000, 2022),
('JOR', 'Potassic Fertilizers', 2130000000, 2022),
('AZE', 'Petroleum', 19400000000, 2022),
('TJK', 'Gold', 64000000, 2022),
('ARE', 'Rolled Tobacco', 4400000000, 2022),
('ISR', 'Diamonds', 10500000000, 2022),
('LAO', 'Electricity', 2380000000, 2022),
('KGZ', 'Gold', 145000000, 2022),
('TKM', 'Petroleum', 9210000000, 2022),
('SGP', 'Glass Working Machines', 1210000000, 2022),
('PSE', 'Glazed Ceramics', 23100000, 2022),
('LBN', 'Diamonds', 439000000, 2022),
('OMN', 'Petroleum', 32800000000, 2022),
('KWT', 'Petroleum', 62600000000, 2022),
('MNG', 'Coal', 6480000000, 2022),
('ARM', 'Copper', 722000000, 2022),
('QAT', 'Petroleum', 66900000000, 2022),
('BHR', 'Iron Ore', 1610000000, 2022),
('TLS', 'Petroleum', 2590000, 2022),
('CYP', 'Passenger and Cargo Ships', 1340000000, 2022),
('BTN', 'Iron Alloys', 251000000, 2022),
('MDV', 'Planes, Helicopters, and Spacecraft', 433000000, 2022),
('BRN', 'Petroleum', 4940000000, 2022),
('GEO', 'Copper', 1030000000, 2022);

COMMIT;
