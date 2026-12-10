PRAGMA foreign_keys = ON;
SELECT * FROM Leverantor;
SELECT * FROM Ravara;
SELECT * FROM Produkt;
SELECT * FROM ReceptRad;
SELECT * FROM Inkop;

SELECT * FROM ReceptRad INNER JOIN Produkt 
    ON ReceptRad.ProduktID = Produkt.ProduktID INNER JOIN Ravara
    ON ReceptRad.Artikelnummer = Ravara.Artikelnummer;

SELECT
    p.Namn AS Produkt,
    r.Namn AS Ravara,
    rr.MangdGram
FROM Produkt AS p INNER JOIN ReceptRad AS rr
    ON p.ProduktID = rr.ProduktID INNER JOIN Ravara AS r
    ON rr.Artikelnummer = r.Artikelnummer;

SELECT
    p.Namn AS Produkt,
    r.Namn AS Ravara,
    l.Namn AS Leverantor
FROM Produkt AS p INNER JOIN ReceptRad AS rr
    ON p.ProduktID = rr.ProduktID INNER JOIN Ravara AS r
    ON rr.Artikelnummer = r.Artikelnummer INNER JOIN Inkop AS i
    ON r.Artikelnummer = i.Artikelnummer INNER JOIN Leverantor AS l
    ON i.LeverantorID = l.LeverantorID;

SELECT
    r.Artikelnummer,
    r.Namn AS Ravara,
    l.Namn AS Leverantor,
    i.GramInkopta,
    i.GramKvar,
    i.PrisPerKg
FROM Inkop AS i INNER JOIN Ravara AS r
    ON i.Artikelnummer = r.Artikelnummer INNER JOIN Leverantor AS l
    ON i.LeverantorID = l.LeverantorID;

INSERT INTO Inkop (InkopID, LeverantorID, Artikelnummer, GramInkopta, GramKvar, PrisPerKg)
VALUES (99, 9999, 1001, 1000, 1000, 25.00);