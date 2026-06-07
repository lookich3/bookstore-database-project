-- Created by Redgate Data Modeler (https://datamodeler.redgate-platform.com)
-- Last modification date: 2026-06-07 20:15:15.407

-- tables
-- Table: Autor
CREATE TABLE Autor (
    id_autora integer  NOT NULL,
    nazwa varchar2(20)  NOT NULL,
    panstwo varchar2(50)  NOT NULL,
    CONSTRAINT Autor_pk PRIMARY KEY (id_autora)
) ;

-- Table: Gatunek
CREATE TABLE Gatunek (
    id_gatunku integer  NOT NULL,
    nazwa varchar2(20)  NOT NULL,
    CONSTRAINT Gatunek_pk PRIMARY KEY (id_gatunku)
) ;

-- Table: Klient
CREATE TABLE Klient (
    id_klienta integer  NOT NULL,
    imie varchar2(20)  NOT NULL,
    nazwisko varchar2(20)  NOT NULL,
    email varchar2(100)  NOT NULL,
    CONSTRAINT Klient_pk PRIMARY KEY (id_klienta)
) ;

-- Table: Ksiazka
CREATE TABLE Ksiazka (
    id_ksiazki integer  NOT NULL,
    nazwa varchar2(100)  NOT NULL,
    CONSTRAINT Ksiazka_pk PRIMARY KEY (id_ksiazki)
) ;

-- Table: Ksiazka_Autor
CREATE TABLE Ksiazka_Autor (
    Ksiazka_id_ksiazki integer  NOT NULL,
    Autor_id_autora integer  NOT NULL,
    CONSTRAINT Ksiazka_Autor_pk PRIMARY KEY (Ksiazka_id_ksiazki,Autor_id_autora)
) ;

-- Table: Ksiazka_Gatunek
CREATE TABLE Ksiazka_Gatunek (
    Ksiazka_id_ksiazki integer  NOT NULL,
    Gatunek_id_gatunku integer  NOT NULL,
    CONSTRAINT Ksiazka_Gatunek_pk PRIMARY KEY (Ksiazka_id_ksiazki,Gatunek_id_gatunku)
) ;

-- Table: Ksiazka_Sklad
CREATE TABLE Ksiazka_Sklad (
    Ksiazka_id_ksiazki integer  NOT NULL,
    Sklad_id_skladu integer  NOT NULL,
    ilosc integer  NOT NULL,
    CONSTRAINT Ksiazka_Sklad_pk PRIMARY KEY (Ksiazka_id_ksiazki,Sklad_id_skladu)
) ;

-- Table: Platnosc
CREATE TABLE Platnosc (
    id_platnosci integer  NOT NULL,
    Zamowienie_id_zamowienia integer  NOT NULL,
    kwota integer  NOT NULL,
    data_platnosci date  NOT NULL,
    CONSTRAINT Platnosc_pk PRIMARY KEY (id_platnosci)
) ;

-- Table: Pozycja_Zamowienia
CREATE TABLE Pozycja_Zamowienia (
    id_pozycji integer  NOT NULL,
    ilosc integer  NOT NULL,
    Zamowienie_id_zamowienia integer  NOT NULL,
    Ksiazka_id_ksiazki integer  NOT NULL,
    CONSTRAINT Pozycja_Zamowienia_pk PRIMARY KEY (id_pozycji)
) ;

-- Table: Sklad
CREATE TABLE Sklad (
    id_skladu integer  NOT NULL,
    lokalizacja varchar2(50)  NOT NULL,
    opis varchar2(100)  NOT NULL,
    CONSTRAINT Sklad_pk PRIMARY KEY (id_skladu)
) ;

-- Table: Zamowienie
CREATE TABLE Zamowienie (
    id_zamowienia integer  NOT NULL,
    Klient_id_klienta integer  NOT NULL,
    data_dostawy date  NOT NULL,
    status varchar2(20)  NOT NULL,
    CONSTRAINT Zamowienie_pk PRIMARY KEY (id_zamowienia)
) ;

-- foreign keys
-- Reference: Ksiazka_Autor_Autor (table: Ksiazka_Autor)
ALTER TABLE Ksiazka_Autor ADD CONSTRAINT Ksiazka_Autor_Autor
    FOREIGN KEY (Autor_id_autora)
    REFERENCES Autor (id_autora);

-- Reference: Ksiazka_Autor_Ksiazka (table: Ksiazka_Autor)
ALTER TABLE Ksiazka_Autor ADD CONSTRAINT Ksiazka_Autor_Ksiazka
    FOREIGN KEY (Ksiazka_id_ksiazki)
    REFERENCES Ksiazka (id_ksiazki);

-- Reference: Ksiazka_Gatunek_Gatunek (table: Ksiazka_Gatunek)
ALTER TABLE Ksiazka_Gatunek ADD CONSTRAINT Ksiazka_Gatunek_Gatunek
    FOREIGN KEY (Gatunek_id_gatunku)
    REFERENCES Gatunek (id_gatunku);

-- Reference: Ksiazka_Gatunek_Ksiazka (table: Ksiazka_Gatunek)
ALTER TABLE Ksiazka_Gatunek ADD CONSTRAINT Ksiazka_Gatunek_Ksiazka
    FOREIGN KEY (Ksiazka_id_ksiazki)
    REFERENCES Ksiazka (id_ksiazki);

-- Reference: Ksiazka_Sklad_Ksiazka (table: Ksiazka_Sklad)
ALTER TABLE Ksiazka_Sklad ADD CONSTRAINT Ksiazka_Sklad_Ksiazka
    FOREIGN KEY (Ksiazka_id_ksiazki)
    REFERENCES Ksiazka (id_ksiazki);

-- Reference: Ksiazka_Sklad_Sklad (table: Ksiazka_Sklad)
ALTER TABLE Ksiazka_Sklad ADD CONSTRAINT Ksiazka_Sklad_Sklad
    FOREIGN KEY (Sklad_id_skladu)
    REFERENCES Sklad (id_skladu);

-- Reference: Platnosc_Zamowienie (table: Platnosc)
ALTER TABLE Platnosc ADD CONSTRAINT Platnosc_Zamowienie
    FOREIGN KEY (Zamowienie_id_zamowienia)
    REFERENCES Zamowienie (id_zamowienia);

-- Reference: Pozycja_Zamowienia_Ksiazka (table: Pozycja_Zamowienia)
ALTER TABLE Pozycja_Zamowienia ADD CONSTRAINT Pozycja_Zamowienia_Ksiazka
    FOREIGN KEY (Ksiazka_id_ksiazki)
    REFERENCES Ksiazka (id_ksiazki);

-- Reference: Pozycja_Zamowienia_Zamowienie (table: Pozycja_Zamowienia)
ALTER TABLE Pozycja_Zamowienia ADD CONSTRAINT Pozycja_Zamowienia_Zamowienie
    FOREIGN KEY (Zamowienie_id_zamowienia)
    REFERENCES Zamowienie (id_zamowienia);

-- Reference: Zamowienie_Klient (table: Zamowienie)
ALTER TABLE Zamowienie ADD CONSTRAINT Zamowienie_Klient
    FOREIGN KEY (Klient_id_klienta)
    REFERENCES Klient (id_klienta);

-- End of file.

