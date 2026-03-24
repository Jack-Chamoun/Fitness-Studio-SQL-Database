CREATE TABLE IF NOT EXISTS person (
  personalausweisnummer INTEGER PRIMARY KEY NOT NULL,
  ortschaft VARCHAR(40) NOT NULL,
  plz NUMERIC(5) NOT NULL,
  strassenname VARCHAR(40) NOT NULL,
  hausnummer NUMERIC(3) NOT NULL,
  geburtsdatum DATE NOT NULL,
  email VARCHAR(40) NOT NULL,
  vorname VARCHAR(40) NOT NULL,
  nachname VARCHAR(40) NOT NULL,
  created_at TIMESTAMPTZ DEFAULT now()
);

CREATE TABLE IF NOT EXISTS tarif (
  tarifname VARCHAR(40) PRIMARY KEY NOT NULL,
  tarif VARCHAR(40) NOT NULL,
  preis FLOAT NOT NULL,
  treuebonus VARCHAR(20),
  rabatt INTEGER NOT NULL,
  created_at TIMESTAMPTZ DEFAULT now()
);

CREATE TABLE IF NOT EXISTS vereinsmitglied (
  personalausweisnummer INTEGER PRIMARY KEY NOT NULL,
  gewichtsklasse VARCHAR(30),
  tarifname VARCHAR(40) NOT NULL,
  created_at TIMESTAMPTZ DEFAULT now(),
  CONSTRAINT vereinsmit_fk_pnr FOREIGN KEY (personalausweisnummer) REFERENCES person(personalausweisnummer) ON DELETE CASCADE,
  CONSTRAINT vereinsmit_fk_tarif FOREIGN KEY (tarifname) REFERENCES tarif(tarifname) ON DELETE CASCADE
);

CREATE TABLE IF NOT EXISTS trainer (
  personalausweisnummer INTEGER PRIMARY KEY NOT NULL,
  gehaltsgruppe VARCHAR(30) NOT NULL,
  kursauswahl VARCHAR(30),
  ausbildungsgrad VARCHAR(30) NOT NULL,
  created_at TIMESTAMPTZ DEFAULT now(),
  CONSTRAINT trainer_fk_person FOREIGN KEY (personalausweisnummer) REFERENCES person(personalausweisnummer) ON DELETE CASCADE
);

CREATE TABLE IF NOT EXISTS messung (
  zeitpunkt DATE NOT NULL,
  personalausweisnummer INTEGER NOT NULL,
  gewicht INTEGER NOT NULL,
  created_at TIMESTAMPTZ DEFAULT now(),
  PRIMARY KEY (zeitpunkt, personalausweisnummer),
  CONSTRAINT messung_fk_vereins FOREIGN KEY (personalausweisnummer) REFERENCES vereinsmitglied(personalausweisnummer) ON DELETE CASCADE
);

CREATE TABLE IF NOT EXISTS ware (
  warenname VARCHAR(40) PRIMARY KEY NOT NULL,
  bestand INTEGER NOT NULL,
  created_at TIMESTAMPTZ DEFAULT now()
);

CREATE TABLE IF NOT EXISTS ausruestung (
  herstellernummer INTEGER PRIMARY KEY NOT NULL,
  warenname VARCHAR(40) NOT NULL,
  groesse INTEGER NOT NULL,
  created_at TIMESTAMPTZ DEFAULT now(),
  CONSTRAINT ausruestung_fk_ware FOREIGN KEY (warenname) REFERENCES ware(warenname) ON DELETE CASCADE
);

CREATE TABLE IF NOT EXISTS verpflegung (
  mhd DATE PRIMARY KEY NOT NULL,
  warenname VARCHAR(40) NOT NULL,
  preis FLOAT NOT NULL,
  created_at TIMESTAMPTZ DEFAULT now(),
  CONSTRAINT verpflegung_fk_ware FOREIGN KEY (warenname) REFERENCES ware(warenname) ON DELETE CASCADE
);

CREATE TABLE IF NOT EXISTS lagerplatz (
  warenname VARCHAR(40) PRIMARY KEY NOT NULL,
  created_at TIMESTAMPTZ DEFAULT now(),
  CONSTRAINT ware_fk_ware FOREIGN KEY (warenname) REFERENCES ware(warenname) ON DELETE CASCADE
);

CREATE TABLE IF NOT EXISTS perwar (
  personalausweisnummer INTEGER NOT NULL,
  warenname VARCHAR(40) NOT NULL,
  created_at TIMESTAMPTZ DEFAULT now(),
  PRIMARY KEY (personalausweisnummer, warenname),
  CONSTRAINT perwar_fk1_person FOREIGN KEY (personalausweisnummer) REFERENCES person(personalausweisnummer) ON DELETE CASCADE,
  CONSTRAINT perwar_fk2_ware FOREIGN KEY (warenname) REFERENCES ware(warenname) ON DELETE CASCADE
);

ALTER TABLE person ENABLE ROW LEVEL SECURITY;
ALTER TABLE tarif ENABLE ROW LEVEL SECURITY;
ALTER TABLE vereinsmitglied ENABLE ROW LEVEL SECURITY;
ALTER TABLE trainer ENABLE ROW LEVEL SECURITY;
ALTER TABLE messung ENABLE ROW LEVEL SECURITY;
ALTER TABLE ware ENABLE ROW LEVEL SECURITY;
ALTER TABLE ausruestung ENABLE ROW LEVEL SECURITY;
ALTER TABLE verpflegung ENABLE ROW LEVEL SECURITY;
ALTER TABLE lagerplatz ENABLE ROW LEVEL SECURITY;
ALTER TABLE perwar ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Allow public read on person" ON person FOR SELECT USING (true);
CREATE POLICY "Allow public read on tarif" ON tarif FOR SELECT USING (true);
CREATE POLICY "Allow public read on vereinsmitglied" ON vereinsmitglied FOR SELECT USING (true);
CREATE POLICY "Allow public read on trainer" ON trainer FOR SELECT USING (true);
CREATE POLICY "Allow public read on messung" ON messung FOR SELECT USING (true);
CREATE POLICY "Allow public read on ware" ON ware FOR SELECT USING (true);
CREATE POLICY "Allow public read on ausruestung" ON ausruestung FOR SELECT USING (true);
CREATE POLICY "Allow public read on verpflegung" ON verpflegung FOR SELECT USING (true);
CREATE POLICY "Allow public read on lagerplatz" ON lagerplatz FOR SELECT USING (true);
CREATE POLICY "Allow public read on perwar" ON perwar FOR SELECT USING (true);