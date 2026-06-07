-- Książki, których nazwa ma więcej niż 5 znaków
SELECT
    id_ksiazki,
    nazwa
FROM Ksiazka
WHERE LENGTH(nazwa) > 5;

-- Wszystkie zamówienia z datą dostawy w czerwcu 2025 roku
SELECT
    *
FROM Zamowienie
WHERE data_dostawy BETWEEN DATE '2025-06-01' AND DATE '2025-06-30';

-- Najwcześniejsza i najpóźniejsza data dostawy
SELECT
    MIN(data_dostawy) AS najwczesniejsza_data_dostawy,
    MAX(data_dostawy) AS najpozniejsza_data_dostawy
FROM Zamowienie;

-- Dla każdej książki wyświetlamy jej gatunek
SELECT
    k.id_ksiazki,
    k.nazwa AS ksiazka,
    g.nazwa AS gatunek
FROM Ksiazka k
JOIN Ksiazka_Gatunek kg
    ON k.id_ksiazki = kg.Ksiazka_id_ksiazki
JOIN Gatunek g
    ON kg.Gatunek_id_gatunku = g.id_gatunku;

-- Składy bez dostępnych książek
-- Uwzględnia także sytuację, gdy skład ma wpisy w tabeli Ksiazka_Sklad, ale ilość książek wynosi 0
SELECT
    s.id_skladu,
    s.lokalizacja
FROM Sklad s
LEFT JOIN Ksiazka_Sklad ks
    ON s.id_skladu = ks.Sklad_id_skladu
GROUP BY
    s.id_skladu,
    s.lokalizacja
HAVING COALESCE(SUM(ks.ilosc), 0) = 0;

-- Dla każdego gatunku liczymy liczbę przypisanych książek
-- LEFT JOIN pozwala pokazać także gatunki, do których nie przypisano jeszcze żadnej książki
SELECT
    g.nazwa AS gatunek,
    COUNT(kg.Ksiazka_id_ksiazki) AS liczba_ksiazek
FROM Gatunek g
LEFT JOIN Ksiazka_Gatunek kg
    ON g.id_gatunku = kg.Gatunek_id_gatunku
GROUP BY
    g.id_gatunku,
    g.nazwa
ORDER BY
    liczba_ksiazek DESC;

-- Liczba dostępnych książek w każdym składzie
-- LEFT JOIN pokazuje również składy, w których nie ma żadnych książek
SELECT
    s.id_skladu,
    s.lokalizacja,
    COALESCE(SUM(ks.ilosc), 0) AS liczba_ksiazek
FROM Sklad s
LEFT JOIN Ksiazka_Sklad ks
    ON s.id_skladu = ks.Sklad_id_skladu
GROUP BY
    s.id_skladu,
    s.lokalizacja
ORDER BY
    liczba_ksiazek DESC;


-- Liczba książek napisanych przez każdego autora
-- LEFT JOIN pokazuje także autorów, do których nie przypisano jeszcze żadnej książki
SELECT
    a.id_autora,
    a.nazwa AS autor,
    COUNT(ka.Ksiazka_id_ksiazki) AS liczba_ksiazek
FROM Autor a
LEFT JOIN Ksiazka_Autor ka
    ON a.id_autora = ka.Autor_id_autora
GROUP BY
    a.id_autora,
    a.nazwa
ORDER BY
    liczba_ksiazek DESC;


-- Średnia kwota płatności dla każdego zamówienia
SELECT
    p.Zamowienie_id_zamowienia AS id_zamowienia,
    ROUND(AVG(p.kwota), 2) AS srednia_kwota_platnosci
FROM Platnosc p
GROUP BY
    p.Zamowienie_id_zamowienia
ORDER BY
    srednia_kwota_platnosci DESC;


-- Zamówienia, które mają więcej niż dwie pozycje
SELECT
    z.id_zamowienia,
    COUNT(pz.id_pozycji) AS liczba_pozycji
FROM Zamowienie z
JOIN Pozycja_Zamowienia pz
    ON z.id_zamowienia = pz.Zamowienie_id_zamowienia
GROUP BY
    z.id_zamowienia
HAVING COUNT(pz.id_pozycji) > 2
ORDER BY
    liczba_pozycji DESC;


-- Średnia liczba pozycji przypadająca na jedno zamówienie
-- LEFT JOIN uwzględnia także zamówienia, które nie mają jeszcze żadnych pozycji
SELECT
    ROUND(AVG(pozycje.liczba_pozycji), 2) AS srednia_liczba_pozycji_na_zamowienie
FROM (
    SELECT
        z.id_zamowienia,
        COUNT(pz.id_pozycji) AS liczba_pozycji
    FROM Zamowienie z
    LEFT JOIN Pozycja_Zamowienia pz
        ON z.id_zamowienia = pz.Zamowienie_id_zamowienia
    GROUP BY
        z.id_zamowienia
) pozycje;

-- Lista zamówień razem z danymi klienta
SELECT
    z.id_zamowienia,
    k.imie,
    k.nazwisko,
    k.email,
    z.data_dostawy,
    z.status
FROM Zamowienie z
JOIN Klient k
    ON z.Klient_id_klienta = k.id_klienta
ORDER BY
    z.data_dostawy DESC;

-- Liczba zamówień złożonych przez każdego klienta
SELECT
    k.id_klienta,
    k.imie,
    k.nazwisko,
    COUNT(z.id_zamowienia) AS liczba_zamowien
FROM Klient k
LEFT JOIN Zamowienie z
    ON k.id_klienta = z.Klient_id_klienta
GROUP BY
    k.id_klienta,
    k.imie,
    k.nazwisko
ORDER BY
    liczba_zamowien DESC;
