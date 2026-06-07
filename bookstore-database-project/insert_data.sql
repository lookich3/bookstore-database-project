-- Klienci
INSERT INTO Klient (id_klienta, imie, nazwisko, email) VALUES
(1, 'Jan', 'Kowalski', 'jan.kowalski@example.com'),
(2, 'Anna', 'Nowak', 'anna.nowak@example.com'),
(3, 'Piotr', 'Zielinski', 'piotr.zielinski@example.com'),
(4, 'Maria', 'Wisniewska', 'maria.wisniewska@example.com');


-- Autorzy
INSERT INTO Autor (id_autora, nazwa, panstwo) VALUES
(1, 'Boleslaw Prus', 'Polska'),
(2, 'Adam Mickiewicz', 'Polska'),
(3, 'Henryk Sienkiewicz', 'Polska'),
(4, 'Robert C. Martin', 'USA'),
(5, 'Autor bez ksiazki', 'Nieznane');

-- Gatunki
INSERT INTO Gatunek (id_gatunku, nazwa) VALUES
(1, 'Powiesc'),
(2, 'Poezja'),
(3, 'Programowanie'),
(4, 'Historia'),
(5, 'Biografia');


-- Ksiazki
INSERT INTO Ksiazka (id_ksiazki, nazwa) VALUES
(1, 'Lalka'),
(2, 'Pan Tadeusz'),
(3, 'Quo Vadis'),
(4, 'Clean Code'),
(5, 'Java Basics'),
(6, 'SQL Guide');


-- Sklady
INSERT INTO Sklad (id_skladu, lokalizacja, opis) VALUES
(1, 'Warszawa', 'Glowny sklad ksiegarni'),
(2, 'Krakow', 'Sklad regionalny'),
(3, 'Gdansk', 'Sklad bez dostepnych ksiazek'),
(4, 'Poznan', 'Nowy sklad bez przypisanych ksiazek');


-- Powiazanie ksiazek z autorami
INSERT INTO Ksiazka_Autor (Ksiazka_id_ksiazki, Autor_id_autora) VALUES
(1, 1),
(2, 2),
(3, 3),
(4, 4),
(5, 4),
(6, 4);


-- Powiazanie ksiazek z gatunkami
INSERT INTO Ksiazka_Gatunek (Ksiazka_id_ksiazki, Gatunek_id_gatunku) VALUES
(1, 1),
(2, 2),
(3, 1),
(4, 3),
(5, 3),
(6, 3);


-- Liczba ksiazek w skladach
INSERT INTO Ksiazka_Sklad (Ksiazka_id_ksiazki, Sklad_id_skladu, ilosc) VALUES
(1, 1, 10),
(2, 1, 5),
(3, 1, 7),
(4, 2, 4),
(5, 2, 8),
(6, 2, 6),
(1, 3, 0);


-- Zamowienia
INSERT INTO Zamowienie (id_zamowienia, Klient_id_klienta, data_dostawy, status) VALUES
(1, 1, DATE '2025-06-05', 'Dostarczone'),
(2, 2, DATE '2025-06-15', 'W trakcie'),
(3, 3, DATE '2025-07-01', 'Anulowane'),
(4, 1, DATE '2025-06-28', 'Dostarczone'),
(5, 4, DATE '2025-05-20', 'Dostarczone');


-- Pozycje zamowien
INSERT INTO Pozycja_Zamowienia
(id_pozycji, ilosc, Zamowienie_id_zamowienia, Ksiazka_id_ksiazki) VALUES
(1, 1, 1, 1),
(2, 1, 1, 2),

(3, 2, 2, 4),
(4, 1, 2, 5),
(5, 1, 2, 6),

(6, 1, 3, 3),

(7, 2, 4, 1),
(8, 1, 4, 4),

(9, 1, 5, 2);


-- Platnosci
INSERT INTO Platnosc (id_platnosci, Zamowienie_id_zamowienia, kwota, data_platnosci) VALUES
(1, 1, 80, DATE '2025-06-01'),
(2, 2, 120, DATE '2025-06-10'),
(3, 2, 60, DATE '2025-06-12'),
(4, 3, 45, DATE '2025-06-25'),
(5, 4, 100, DATE '2025-06-26'),
(6, 5, 55, DATE '2025-05-18');