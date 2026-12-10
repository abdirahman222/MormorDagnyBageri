PRAGMA foreign_keys = ON;
INSERT INTO Leverantor(LeverantorID, Namn, Adress, Kontaktperson, Telefon, Epost)
VALUES
    (1, 'Pågen', 'Kopparbergsgatan 19', 'Alex Kevin', '031-123456', 'alex@pagen.se'),
    (2, 'Skåne-möllan', 'Silosgatan 5', 'Eric Larsson', '031-654321', 'eric@skanemollan.se');

INSERT INTO Ravara(Artikelnummer, Namn)
VALUES
    (1001, 'Vetemjöl'),
    (1002, 'Socker'),
    (1003, 'Rågmjöl'),
    (1004, 'Havregryn');

INSERT INTO Produkt(ProduktID, Namn)
VALUES
    (1, 'Rågbröd'),
    (2, 'Havrekaka');

INSERT INTO ReceptRad(ProduktID, Artikelnummer, MangdGram)
VALUES
    (1, 1001, 500),
    (1, 1002, 10),
    (1, 1003, 150),
    (1, 1004, 20),
    (2, 1001, 200),
    (2, 1002, 150),
    (2, 1004, 100);

INSERT INTO Inkop(InkopID, LeverantorID, Artikelnummer, GramInkopta, GramKvar, PrisPerKg)
VALUES
    (1, 1, 1001, 25000, 12000, 24.90),
    (2, 2, 1002, 10000, 4000, 18.90),
    (3, 1, 1003, 8000, 6000, 22.50),
    (4, 2, 1004, 2000, 1500, 26.90);