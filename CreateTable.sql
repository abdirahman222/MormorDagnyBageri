PRAGMA foreign_keys = ON;
 
DROP TABLE IF EXISTS Inkop;
DROP TABLE IF EXISTS ReceptRad;
DROP TABLE IF EXISTS Produkt;
DROP TABLE IF EXISTS Ravara;
DROP TABLE IF EXISTS Leverantor;
 
CREATE TABLE Leverantor(
    LeverantorID INTEGER PRIMARY KEY,
    Namn VARCHAR(50) NOT NULL,
    Adress VARCHAR(80) NOT NULL,
    Kontaktperson VARCHAR(50) NOT NULL,
    Telefon VARCHAR(20) NOT NULL,
    Epost VARCHAR(100) NOT NULL
);
 
CREATE TABLE Ravara(
    Artikelnummer INTEGER PRIMARY KEY,
    Namn VARCHAR(50) NOT NULL
);
 
CREATE TABLE Produkt(
    ProduktID INTEGER PRIMARY KEY,
    Namn VARCHAR(50) NOT NULL
);
 
CREATE TABLE ReceptRad(
    ProduktID INTEGER NOT NULL,
    Artikelnummer INTEGER NOT NULL,
    MangdGram INTEGER NOT NULL,
    CONSTRAINT pk_receptrad PRIMARY KEY(ProduktID, Artikelnummer),
    CONSTRAINT fk_produkt FOREIGN KEY(ProduktID) REFERENCES Produkt(ProduktID),
    CONSTRAINT fk_ravara FOREIGN KEY(Artikelnummer) REFERENCES Ravara(Artikelnummer)
);
 
CREATE TABLE Inkop(
    InkopID INTEGER PRIMARY KEY,
    LeverantorID INTEGER NOT NULL,
    Artikelnummer INTEGER NOT NULL,
    GramInkopta INTEGER NOT NULL,
    GramKvar INTEGER NOT NULL,
    PrisPerKg FLOAT NOT NULL,
    CONSTRAINT fk_leverantor FOREIGN KEY(LeverantorID) REFERENCES Leverantor(LeverantorID),
    CONSTRAINT fk_ravara FOREIGN KEY(Artikelnummer) REFERENCES Ravara(Artikelnummer)
); 