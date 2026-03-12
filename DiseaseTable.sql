USE world;

START TRANSACTION;

CREATE TABLE Disease (
    ID VARCHAR(3) PRIMARY KEY,
    Name VARCHAR(255) NOT NULL,
    Type VARCHAR(50) NOT NULL,
    Scale INT NOT NULL,
    Cure ENUM('Yes', 'No') NOT NULL,
    Vaccine ENUM('Yes', 'No') NOT NULL,
    CountryCode CHAR(3) NOT NULL,
    CityID INT(11) NOT NULL,
    CONSTRAINT fk_disease_country FOREIGN KEY (CountryCode) REFERENCES Country(Code),
    CONSTRAINT fk_disease_city FOREIGN KEY (CityID) REFERENCES City(ID)
);

INSERT INTO Disease (ID, Name, Type, Scale, Cure, Vaccine, CountryCode, CityID) VALUES
('A1', 'Influenza', 'Viral', 6, 'Yes', 'Yes', 'USA', 3793),
('B1', 'Malaria', 'Parasitic', 8, 'Yes', 'No', 'NGA', 2776),
('C1', 'Diabetes Mellitus', 'Metabolic', 7, 'No', 'No', 'IND', 1025),
('D1', 'Tuberculosis', 'Bacterial', 9, 'Yes', 'Yes', 'ZAF', 733),
('E1', 'Ebola Virus', 'Viral', 10, 'No', 'Yes', 'COD', 2303),
('F1', 'Hepatitis B', 'Viral', 7, 'No', 'Yes', 'CHN', 1890),
('G1', 'Dengue Fever', 'Viral', 6, 'No', 'Yes', 'BRA', 206),
('H1', 'Cholera', 'Bacterial', 8, 'Yes', 'Yes', 'BGD', 150),
('I1', 'Alzheimer\'s Disease', 'Neurodegenerative', 9, 'No', 'No', 'GBR', 456),
('J1', 'HIV/AIDS', 'Viral', 10, 'No', 'No', 'ZWE', 4068),
('K1', 'Rabies', 'Viral', 10, 'No', 'Yes', 'IND', 1024);

COMMIT;
