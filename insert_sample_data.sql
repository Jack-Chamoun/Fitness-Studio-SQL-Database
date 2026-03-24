INSERT INTO tarif (tarif, preis, tarifname, treuebonus, rabatt)
VALUES 
  ('basictarif', 10, 'Basic', NULL, 10),
  ('premiumtarif', 25, 'Premium', NULL, 20)
ON CONFLICT (tarifname) DO NOTHING;

INSERT INTO person (personalausweisnummer, ortschaft, plz, strassenname, hausnummer, geburtsdatum, email, vorname, nachname)
VALUES 
  (111111, 'Kriegshaber', 86156, 'Martinstraße', 5, '1999-11-03', 'MariaSchmid@freenet.de', 'Maria', 'Schmid'),
  (111112, 'Stadtbergen', 86391, 'Bürgermeisterstraße', 1, '1999-01-01', 'hannesMüller@gmx.de', 'Hannes', 'Müller'),
  (111113, 'Kriegshaber', 86156, 'Neuestraße', 13, '1987-05-14', 'muratkayacik@gmx.de', 'Murat', 'Kayacik'),
  (111114, 'Oberhausen', 86154, 'Bahnhofstraße', 13, '2001-02-25', 'Leahöller@gmail.com', 'Lea', 'Höller'),
  (111115, 'Augsburg', 86150, 'Hauptstraße', 28, '2002-05-05', 'AnnaMüller@freenet.de', 'Anna', 'Müller'),
  (111116, 'Augsburg', 86150, 'Hauptstraße', 5, '2005-10-11', 'MarieSchmidt@gmx.de', 'Marie', 'Schmidt'),
  (111117, 'Hochzoll', 86163, 'Schillerstraße', 2, '2010-12-24', 'AnnaHaas@gmail.de', 'Anna', 'Haas'),
  (111118, 'Stadtbergen', 86391, 'Goethestraße', 11, '2003-04-05', 'TomThomas@freenet.de', 'Tom', 'Thomas'),
  (111119, 'Oberhausen', 86154, 'Mozartstraße', 32, '2004-09-28', 'MaxMustermann@gmail.de', 'Max', 'Mustermann'),
  (111120, 'Kriegshaber', 86156, 'Beethovenstraße', 10, '2000-01-02', 'TimMuster@gmx.de', 'Tim', 'Muster')
ON CONFLICT (personalausweisnummer) DO NOTHING;

INSERT INTO trainer (personalausweisnummer, gehaltsgruppe, kursauswahl, ausbildungsgrad)
VALUES 
  (111111, 'Minijob', NULL, 'Grundausbildung'),
  (111112, 'Vollzeit', 'Gruppe', 'Fortgeschritten'),
  (111113, 'Teilzeit', 'Einzel', 'Fortgeschritten'),
  (111114, 'Vollzeit', 'Gruppe + Einzel', 'Grundausbildung')
ON CONFLICT (personalausweisnummer) DO NOTHING;

INSERT INTO vereinsmitglied (personalausweisnummer, gewichtsklasse, tarifname)
VALUES 
  (111115, 'Leichtgewicht', 'Basic'),
  (111114, 'Mittelgewicht', 'Basic'),
  (111116, 'Mittelgewicht', 'Basic'),
  (111117, 'Schwergewicht', 'Premium'),
  (111118, 'Mittelgewicht', 'Premium'),
  (111119, 'Mittelgewicht', 'Basic'),
  (111120, NULL, 'Premium')
ON CONFLICT (personalausweisnummer) DO NOTHING;

INSERT INTO messung (zeitpunkt, personalausweisnummer, gewicht)
VALUES 
  ('2022-10-10', 111115, 59),
  ('2022-11-10', 111115, 60),
  ('2022-10-10', 111116, 72),
  ('2022-11-10', 111116, 74),
  ('2022-10-05', 111117, 90),
  ('2022-11-05', 111117, 89),
  ('2022-10-03', 111118, 72),
  ('2022-11-03', 111118, 72),
  ('2022-10-21', 111119, 69),
  ('2022-11-21', 111119, 66)
ON CONFLICT (zeitpunkt, personalausweisnummer) DO NOTHING;

INSERT INTO ware (warenname, bestand)
VALUES 
  ('Boxring', 2),
  ('Boxsack', 20),
  ('roteBoxhandschuhe', 5),
  ('schwarzeBoxhandschuhe', 5),
  ('grueneBoxhandschuhe', 4),
  ('ProteinriegelVanille', 40),
  ('ProteinriegelSchokolade', 40),
  ('ProteinriegelErdbeer', 30)
ON CONFLICT (warenname) DO NOTHING;

INSERT INTO ausruestung (warenname, herstellernummer, groesse)
VALUES 
  ('Boxring', 12345, 50),
  ('roteBoxhandschuhe', 24680, 8),
  ('schwarzeBoxhandschuhe', 24681, 10),
  ('grueneBoxhandschuhe', 24682, 4)
ON CONFLICT (herstellernummer) DO NOTHING;

INSERT INTO verpflegung (warenname, mhd, preis)
VALUES 
  ('ProteinriegelVanille', '2024-10-10', 2.50),
  ('ProteinriegelVanille', '2023-10-10', 2.50),
  ('ProteinriegelSchokolade', '2024-08-10', 1.50),
  ('ProteinriegelSchokolade', '2022-11-10', 1.50),
  ('ProteinriegelErdbeer', '2022-10-08', 0.50)
ON CONFLICT (mhd) DO NOTHING;

INSERT INTO lagerplatz (warenname)
VALUES 
  ('Boxring'),
  ('Boxsack'),
  ('roteBoxhandschuhe'),
  ('schwarzeBoxhandschuhe'),
  ('grueneBoxhandschuhe'),
  ('ProteinriegelVanille'),
  ('ProteinriegelSchokolade'),
  ('ProteinriegelErdbeer')
ON CONFLICT (warenname) DO NOTHING;

INSERT INTO perwar (personalausweisnummer, warenname)
VALUES 
  (111115, 'ProteinriegelSchokolade'),
  (111116, 'ProteinriegelSchokolade'),
  (111118, 'ProteinriegelErdbeer'),
  (111115, 'grueneBoxhandschuhe'),
  (111117, 'schwarzeBoxhandschuhe')
ON CONFLICT (personalausweisnummer, warenname) DO NOTHING;